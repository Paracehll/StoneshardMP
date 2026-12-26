using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Areas;

// The wilds' road ambush - "Ambush!": a room built in the open leaves a trigger on a road (o_ambush_trigger, from
// o_biome_generation_controller's user event 12, a roll of the tile's AmbushChance - every wild tile carries 3),
// which lets a brigand group out around the player who walks onto it. The trigger stands in every game - a place is
// built alike everywhere (WorldSync) - but each game's fires on its own player and lets its own group out: a
// follower's brigands were units the owner never had, fighting on their own till the roster took them away - and the
// caravan camp's people being each game's own (AreaUnits), those bandits beat a follower's own copies of Verren's
// people to death at the camp, whose dying the caravan's shared state carries to everyone (scr_caravanFollowerRemove
// on their Destroy) - the whole caravan's people gone for all, from a fight only one game saw. The ambush is the
// place owner's fight now, as every other: a follower's trigger cries the ambush and stops their player, and asks
// the owner to let the group out around their stand-in - the owner's units, streamed back to the follower with the
// rest. The owner's own trigger fires as the game lets it. (Legacy: none - the ambush is the game's own, and single
// player's alone before this.)
public sealed class AmbushSync
{
    // (The game's ring: how far out the group stands, how far round each try is, and how far round it goes.)
    private const double Reach = 350, Try = 72, Round = 1800;

    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;
    private int _passed, _letOut;

    public AmbushSync(ModContext context, Session session, AreaOwnership ownership, PlayerManager players,
        Func<bool> inSharedWorld)
    {
        _session = session;
        _ownership = ownership;
        _players = players;
        _inSharedWorld = inSharedWorld;
        session.On<AmbushTriggeredPacket>(Receive);
        context.OnCode("gml_Object_o_ambush_trigger_Step_0", before: Before);
    }

    /// <summary>Dev tools: a line on where it's got to.</summary>
    public string DevSummary => $"ambushes passed on {_passed}, let out {_letOut}";

    private bool Ready => _session.Connected && _inSharedWorld() && Gm.InGame && !Rooms.IsChanging
        && _ownership.Place != null && _ownership.Place == OurPlayer.State()?.Place;

    // A follower's trigger under their player: the cry and the stop are theirs to see, the group the owner's to let
    // out - the game's own Step skipped, whose group would be ours alone, gone when the roster caught up.
    private bool Before(Instance trigger, Instance other)
    {
        if (!Ready || _ownership.Role != AreaRole.Follower
            || !Game.CallBuiltinAs("place_meeting", trigger, trigger, trigger.Get("x"), trigger.Get("y"),
                (int)GameObjectId.o_player).AsBool)
            return false;
        Instance player = OurPlayer.Instance;
        if (player.IsNone || !player.Exists)
            return false;
        // (The game's own word of it: the "Ambush" cry over the player, and their turn ended.)
        Game.CallScript("scr_random_speech", player, "Ambush", 100, player, true);
        Game.CallScript("scr_stop_player", default, true);
        _session.Send(new AmbushTriggeredPacket(_ownership.Place!, player.Get("x").AsReal, player.Get("y").AsReal),
            _ownership.Owner);
        _passed++;
        trigger.Destroy();
        return true;
    }

    // Owner: a follower ambushed - the group let out around their stand-in here, as the game lets one out around the
    // player who walked onto the trigger (o_ambush_trigger's Step): the wilderness group's first slot's brigand, one
    // for each of its slots, on the ring around them, unseen and in the attack state.
    private void Receive(RemotePlayer from, AmbushTriggeredPacket packet)
    {
        if (!Ready || _ownership.Role != AreaRole.Owner || packet.Place != _ownership.Place
            || !_ownership.Others.Contains(from.Slot))
            return;
        Instance standIn = _players.UnitOf(from.Slot);
        if (standIn.IsNone || !standIn.Exists)
            return;
        double x = standIn.Get("x").AsReal, y = standIn.Get("y").AsReal;
        GmValue group = Game.CallScript("scr_surfaceSpawnsGroup", default, "Hostile",
            Game.CallScript("scr_globaltile_generation_get", default, "spawnTier",
                Game.Global["playerGridX"], Game.Global["playerGridY"], 1),
            "Any", "Brigand");
        GmValue slots = group.IsUndefined
            ? GmValue.Undefined
            : Game.CallBuiltin("ds_map_find_value", group, "enemiesList");
        if (slots.IsUndefined || Game.CallBuiltin("ds_list_size", slots).AsReal < 1)
            return;
        int wanted = (int)Game.CallBuiltin("ds_list_size", slots).AsReal;
        GmValue slot = Game.CallBuiltin("ds_list_find_value", slots, 0);
        GmValue mob = GmValue.Undefined;
        if (!slot.IsUndefined && Game.CallBuiltin("ds_list_size", slot).AsReal >= 1)
            mob = Game.CallBuiltin("ds_list_find_value", slot,
                Game.CallBuiltin("irandom", Game.CallBuiltin("ds_list_size", slot).AsReal - 1));
        if (mob.IsUndefined)
            return;
        // (The spawn tier the room's generation rolled, as the trigger reads it off the controller.)
        double tierMin = 1, tierMax = 1;
        foreach (Instance controller in Instances.All(GameObjectId.o_biome_generation_controller))
        {
            tierMin = controller.Get("spawnTierMin").AsReal;
            tierMax = controller.Get("spawnTierMax").AsReal;
            break;
        }
        double offset = Game.CallBuiltin("random", 360.0).AsReal;
        var bounds = RoomBounds();
        int let = 0;
        for (double at = 0; at < Round && let < wanted; at += Try)
        {
            double xx = x + Game.CallBuiltin("lengthdir_x", Reach, at + offset).AsReal;
            double yy = y + Game.CallBuiltin("lengthdir_y", Reach, at + offset).AsReal;
            if (Game.CallScript("scr_pat_prototype", default, xx, yy, 0, 0).AsBool)
                continue;
            if (bounds is { } room && (xx <= 0 || yy <= 0 || xx >= room.Width || yy >= room.Height))
                continue;

            if (Instance.Of(Game.CallScript("scr_enemy_create", default, xx, yy,
                    Game.CallScript("scr_FindMobByTag", default, mob, "Brigand",
                        Game.CallBuiltin("irandom_range", tierMin, tierMax), "", "Any", true), 0))
                is not { IsNone: false } unit || !unit.Exists)
                continue;
            unit.Set("visible", false);
            if (unit.Get("idle_animation") is { Kind: GmKind.Real } idle)
                Game.CallBuiltin("ds_list_clear", idle);
            Game.CallScript("scr_stateAttackAbs", unit);
            // (Its cell blocked for a unit here too (UnitGrids): scr_enemy_create puts it in the position
            // grid only, and its first turn - which registers the cell it steps to - may be a moment off.)
            UnitGrids.Register(unit);
            let++;
        }
        _letOut++;
    }

    // The room's bounds in pixels (the check the game's own Step makes - against the room's width and height); none
    // out of a game - the walkability check alone holds the ring back then.
    private static (double Width, double Height)? RoomBounds()
    {
        if (!Gm.InGame)
            return null;
        double index = Rooms.Current;
        return (Game.CallBuiltin("room_get_width", index).AsReal,
            Game.CallBuiltin("room_get_height", index).AsReal);
    }
}
