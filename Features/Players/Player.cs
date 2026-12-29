using StoneForge;

namespace StoneshardMP.Features.Players;

// Another player's character on our screen (o_stoneshardmp__player): their look, drawn where and as their game draws
// them, with their shadow. It is a passive child of o_enemy, so it occupies its actual cell and the
// game recognizes it as a character, without inheriting the training dummy's protection-class interaction.
// Which player's it is: its mp_slot. What it draws comes from PlayerManager's view of them; their name and
// speech cloud draw on the floating name layer (NameplateLayer), over the buildings a shared depth would put
// in front of them.
public sealed class Player : GameObject
{
    private readonly PlayerManager _manager;

    public Player(PlayerManager manager) : base("player", "o_enemy")
    {
        _manager = manager;
        Sprite = "s_dummy";
    }

    protected override bool ReplacesDraw => true;

    protected override void OnCreate(Instance self)
    {
        // (The writes go by the proxy's id, not the pointer this event borrowed - the same just-made instance
        // the engine's pointer-setter crashed on for the effect echoes; see Effect.OnCreate.)
        Instance me = self.Persist();
        // A direct o_enemy child has the unit machinery but no mob parameter record. Give it a human NPC's record so it
        // reads as a person with human bodyparts and is swappable - not the training dummy, which is itself un-swappable
        // (Planar Exchange and Wormhole refuse it, "不行").
        Units.SetRecord(me, "Alda");
        // o_enemy supplies the normal unit fields, collision and target shape. Keep this proxy passive - no AI, no
        // saves, no dialogue - and with enough local HP that nothing here can destroy it: its player's own game resolves
        // what's done to them (CombatSync). It must still read as breakable (game's words: scr_can_be_broken) and be a
        // normal enemy on its cell, or an arrow, a thrown item or an area spell skips it before damage is even worked
        // out (scr_tile_get_instance passes Unbreakable enemies by). Auto-targeting is kept off it by TargetingSync, not
        // by an is_player_enemy or NPC flag, and CombatSync skips its click event instead, so it stays unclickable
        // without hiding it from the game's damage lookups.
        me["ai_is_on"] = false;
        me["is_neutral"] = true;
        me["is_player_enemy"] = false;
        // Enemies hostile to the player go for it as they would the player: it's in the game's "Player" faction list
        // (the AI table's Player column), out of the record's. An attack on it goes to its player's game.
        Factions.Leave(me);
        me["subfaction_key"] = "Player";
        me["faction_key"] = "Player";
        Factions.Join(me);
        me["is_ignored_by_enemies"] = false;
        me["can_speak"] = false;
        me["roomEntityIsSavable"] = false;
        me["name"] = "Player";
        me["desc"] = "Another player.";
        me["Unbreakable"] = false;
        me["can_broke"] = true;
        me["can_drop_loot"] = false;
        me["is_full_destroy"] = false;
        me["corpse_type"] = -4;
        me["blood_emit"] = false;
        me["blood_ext"] = false;
        me["max_hp"] = 1000000000;
        me["HP"] = 1000000000;
        me["max_mp"] = 1000000000;
        me["MP"] = 1000000000;
        // o_enemy schedules Alarm 2 to derive stats from bSTR/bAGI/etc. A passive visual proxy has none of
        // those base-stat fields, and must never run that calculation.
        me.Alarm[2] = -1;
    }

    // The inherited o_enemy Destroy event has loot and corpse work intended for a real mob. This runs before that
    // event and leaves the proxy with nothing to save, drop, or inspect as a corpse.
    protected override void OnDestroy(Instance self)
    {
        self["is_full_destroy"] = false;
        self["can_drop_loot"] = false;
        self["corpse_type"] = -4;
    }

    protected override void OnStep(Instance self) => _manager.Step(self);

    // (Draw Begin: the game's compositor draws to surfaces, as o_player's own rebuild does here.)
    protected override void OnDrawBegin(Instance self) => _manager.Build(self);

    protected override void OnDraw(Instance self) => _manager.Draw(self);
}
