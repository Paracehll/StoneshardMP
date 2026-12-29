using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Combat;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Players;

// Our player as the others see it - where and how it's drawn, its look and resistances. (Legacy: scr_mp_send_state,
// scr_mp_send_look.)
internal static class OurPlayer
{
    private static readonly string[] Stats = PlayerProfile.AllNames;
    // (Many features ask where we are each frame: worked out once a frame.)
    private static long _stateFrame = -1;
    private static PlayerState? _state;
    private static long _frame;
    // The animation row: which of the player's five sprites (global.playerSpriteArray) is drawn, found among their
    // numbers as last read - the array itself is read again only when the sprite drawn isn't one of them (the game made
    // the sprites again: new gear). Handing a game array back in is what fails: read whenever the sprite changed - every
    // blink - a read raised "array_get :: Index [1] out of range [0]" inside the call, which left the game's error
    // handling broken, and its camera's next array access crashed it, entering or leaving a town or an inn (#56, #66,
    // #67). (Before StoneForge 0.9.6, a reference it no longer held did the same: the second player out of the inn.)
    private static double[] _sprites = Array.Empty<double>();
    private static int _row;
    // (A sprite that isn't one of the five - asleep, say - doesn't have the array read every frame: once a second.)
    private const int ReadEvery = 60;
    private static long _spritesFrame = long.MinValue;

    /// <summary>A new frame (the mod's Tick): what we worked out last frame is old now.</summary>
    public static void NewFrame() => _frame++;

    /// <summary>Where we are (WorldMap.Place): the room, "#f&lt;floor&gt;" in a dungeon (every floor of one is the same
    /// room), and "@x_y", the world-map cell (neighbouring areas of the world map are built in the same room). Null with
    /// no game world - or no player.</summary>
    public static string? Place => State()?.Place;

    /// <summary>Where and how our player is drawn this frame (null with no player): the place, what o_player draws
    /// with - stX / stY / stScale* (scr_spriteTransformUpdate: the bob and lean), frame, animation row, depth, visible,
    /// tilt, hit flash (diss), alpha - its shadow as scr_draw_self_shadow places it, its cell, its health and energy.</summary>
    public static PlayerState? State()
    {
        if (_stateFrame == _frame)
            return _state;
        _stateFrame = _frame;
        _state = ReadState();
        return _state;
    }

    /// <summary>Our player's instance (none with no player).</summary>
    public static Instance Instance => Instances.All(GameObjectId.o_player).FirstOrDefault();

    private static PlayerState? ReadState()
    {
        Instance player = Instance;
        if (player.IsNone || WorldMap.Place is not { } place)
            return null;

        double V(string name) => player.Get(name).AsReal;
        double sprite = V("sprite_index");
        int found = Array.IndexOf(_sprites, sprite);
        if (found < 0 && _frame - _spritesFrame >= ReadEvery)
        {
            _spritesFrame = _frame;
            ReadSprites();
            found = Array.IndexOf(_sprites, sprite);
        }
        if (found >= 0)
            _row = found;
        int row = _row;
        // (The player's shadow is never shifted: shadow_spr_shift is o_unit's [0, 0], and no character changes it.)
        const double shiftX = 0, shiftY = 0;
        double shadowAlpha = 0;
        if (V("isGround") == 1 && !player.Get("hasFootwave").AsBool && !player.Get("is_sleeping").AsBool
            && (player.Get("is_life").AsBool || V("image_speed") == 0))
            shadowAlpha = V("shadow_spr_alpha") * V("shadow_spr_alpha_multiplier");
        double scaleX = V("image_xscale"), scaleY = V("image_yscale"), shadowScale = V("shadow_scale");
        return new PlayerState(place, (float)V("stX"), (float)V("stY"), (float)V("stScaleX"), (float)V("stScaleY"),
            (float)V("image_index"), (byte)row, (int)V("depth"), player.Get("visible").AsBool, (float)V("image_angle"),
            (float)V("diss"), (float)V("image_alpha"), (int)V("shadow_spr"),
            (float)(V("draw_x") + shiftX * scaleX * shadowScale), (float)(V("draw_y") + (5.5 + shiftY) * shadowScale),
            (float)(scaleX * shadowScale), (float)(scaleY * shadowScale), (float)shadowAlpha,
            (short)Math.Truncate(V("xx") / 26), (short)Math.Truncate(V("yy") / 26),
            (float)V("HP"), (float)V("max_hp"), (float)V("MP"), (float)V("max_mp"));
    }

    // The player's five sprites' numbers (global.playerSpriteArray), each read within the array's length: one past its
    // end is an error in the game. A read that fails keeps the last.
    private static void ReadSprites()
    {
        try
        {
            using GmArray? sprites = Game.Global["playerSpriteArray"].AsArray;
            int length = sprites == null ? 0 : Math.Min(sprites.Length, 5);
            var read = new double[length];
            for (int i = 0; i < length; i++)
                read[i] = sprites![i].AsReal;
            _sprites = read;
        }
        catch (GameCallException) { }
    }

    /// <summary>The values the game's enemy-style inspection card reads from a unit's resistances, and the defensive
    /// stats a real attack on us resolves against (dodge, protection, block, and whether we can block), "|" between
    /// ("" with no player): sent apart from the state - equipment and buffs change them, rarely.</summary>
    public static string Profile()
    {
        Instance player = Instance;
        if (player.IsNone)
            return "";
        var values = new string[Stats.Length];
        for (int i = 0; i < values.Length; i++)
        {
            string name = Stats[i];
            // (can_block isn't a stored stat: the game decides it from our hands - a shield - so it's read as the game reads it.)
            values[i] = name == "can_block"
                ? CanBlock(player) ? "1" : "0"
                : player.Get(name) is { IsUndefined: false } value ? value.AsString : "0";
        }
        return string.Join("|", values);
    }

    // (The icon object, by name: the game's enum has no member for it - looked up once it's found.)
    private static int _icoObject = -1;

    /// <summary>Our skills as the inspection card shows them, "|" between the two halves ("" with no player): the
    /// active skills on our fast panel - the skill instances the panel owns, by their slot, each with the turns left
    /// on its cooldown (KD in its skill map, as its icon reads it) - and our open passive skills, by object name.
    /// Sent apart from the profile, like it: casting, swapping a bar or learning a passive changes them.</summary>
    public static string Skills()
    {
        Instance player = Instance;
        if (player.IsNone)
            return "";
        Instance me = player.Persist();
        if (_icoObject < 0)
            _icoObject = Gm.AssetGetIndex("o_skill_ico");
        var actives = new List<(int Number, string Name, float Kd)>();
        var seen = new HashSet<string>();
        foreach (Instance skill in Instances.All(GameObjectId.o_skill))
        {
            if (skill.IsNone || !skill.Exists)
                continue;
            int obj = skill.Get("object_index").AsInt;
            // (The menu's icons and the passives are under the icon object; stances and the attack-mode shot are
            // skills of a sort, but none a player picks - and none the card shows for an enemy either.)
            if (_icoObject >= 0 && Gm.ObjectIsAncestor(obj, _icoObject))
                continue;
            if (Gm.ObjectIsAncestor(obj, (int)GameObjectId.o_skill_passive))
                continue;
            string objName = Gm.ObjectGetName(obj);
            if (objName.Contains("Attitude") || objName.Contains("attack_mode_shot"))
                continue;
            if (!Handles.Owner(skill.Get("owner")).Persist().Equals(me))
                continue;
            if (skill.Get("skill") is not { Kind: GmKind.String } nameValue || nameValue.AsString.Length == 0
                || !seen.Add(nameValue.AsString))
                continue;
            // (The card makes each active's icon from its name - o_skill_<name>_ico - and a panel skill with none
            // (Set Campfire, the butchering Flaying) stops the game there: "object <undefined> isn't interactive".
            // The card could never show those for anyone, so they are not sent.)
            if (Gm.AssetGetIndex("o_skill_" + nameValue.AsString.ToLowerInvariant() + "_ico") < 0)
                continue;
            float kd = 0;
            if (skill.Get("map_skills").AsDsMap is { } map && map.GetMap(nameValue.AsString) is { } entry)
                kd = (float)entry.Get("KD", 0).AsReal;
            actives.Add((skill.Get("number").AsInt, nameValue.AsString, kd));
        }
        // (By their panel slot, as the game lays them out.)
        actives.Sort((a, b) => a.Number != b.Number
            ? a.Number.CompareTo(b.Number)
            : string.CompareOrdinal(a.Name, b.Name));
        var passives = new List<string>();
        foreach (Instance passive in Instances.All(GameObjectId.o_skill_passive))
        {
            if (passive.IsNone || !passive.Exists || !passive.Get("is_open").AsBool)
                continue;
            if (!Handles.Owner(passive.Get("owner")).Persist().Equals(me))
                continue;
            passives.Add(Gm.ObjectGetName(passive.Get("object_index").AsInt));
        }
        passives.Sort(StringComparer.Ordinal);
        return new PlayerSkills(actives.Select(active => (active.Name, active.Kd)).ToArray(), passives.ToArray()).ToString();
    }

    // Whether our player can block: the game's own check for it - a shield (or "all") in either hand.
    private static bool CanBlock(Instance player)
    {
        try { return Game.CallScript("scr_is_weapon_type_any_hand", player, "shield").AsBool; }
        catch (GameCallException) { return false; }
    }

    /// <summary>Our player's look as JSON ("" before the game has one): the layers o_player composites its sprite from,
    /// its frame grid, ground and body sprites, and each layer's origins here (CharacterLook) - another game builds our
    /// sprites from it.</summary>
    public static string Look() => CharacterLook.OfPlayer()?.ToJson() ?? "";
}
