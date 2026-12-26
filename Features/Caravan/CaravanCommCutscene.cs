using System;
using StoneForge;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Caravan;

// Verren's caravan talk - the walk over to the player and the conversation that follows it (verren_comm1,
// verren_comm2) - is the game's one-time cutscene: its trigger (the cutscene controller's stop, its user event 1)
// runs where the caravan's rebuild leaves it, and only in the game that bought the upgrade (the purchase's key,
// global.caravanUpgradeKeyLast, is that game's own), and it's spent the moment the walk is made - the telling
// marked (scr_dialogue_is_first_talk) and the controller's walk mark (canDoCaravanUpgradesVerrenWalkCutscene)
// put off. A trigger that never ran, or ran and whose walk's ending talk was refused (a dialogue window open at
// the walk's end, or the telling already marked), leaves the talk unmade for good - and the caravan's talk option
// (the hub's Communications branch) waits on the conversation's own marks (verrenCommA00, verrenCommB05), which
// only the conversation's telling sets. In a shared world the chain has more ways to come up short: the upgrade
// list the trigger counts travel between games and can be stale where it stands, and the walk's end starts its
// talk through the talk's own guard, which refuses a start another player's hold stands in the way of.
// So the camp is looked over while Verren stands in it: a talk that's due - by the trigger's own counts, four
// upgrades open for the first, ten with the pigeon and the network open for the second, the telling still
// unmarked - and unmade is made here as the game's trigger would make it: the controller's walk mark put off
// first, as the game puts it off (the walk's end stops the cutscene, and the stop runs the trigger again - with
// the mark still on, a talk refused there would have a second walk made after it, and a third), and then the walk
// made, Verren walking to the player and the talk starting as its end does. A talk refused three times in one
// stay is left for now, till the camp is left and reached again. And the camp's state is said in the log once a
// stay while the first talk's mark is off - the counts, the marks, the game's walk controller and its mark, the
// purchase's key - so a trigger that never ran, or ran on counts that weren't there, can be seen. The final
// upgrade's cutscene (verren_upgrade_final), which the trigger sets in place of either talk, is left to the
// game's own trigger: that's a quest's beat, not the caravan's talk. Nothing sent between games changed: the
// talk's marks travel as they always have (QuestSync), and a talk made in any one game is everyone's.
public sealed class CaravanCommCutscene
{
    // How many times a talk is made in one stay before it's left for now.
    private const int Attempts = 3;

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;

    // The talk due now, what's been said of the camp (once a stay), the walks made for it, and whether it's
    // been left for now.
    private string? _due;
    private string? _said;
    private int _made, _attempts;
    private bool _given;
    private DateTime _next = DateTime.UnixEpoch;

    public CaravanCommCutscene(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
    }

    /// <summary>Dev tools: a line on where it's got to.</summary>
    public string DevSummary => $"caravan comm: {(_due ?? "no talk due")}, walks made {_made}"
        + (_given ? ", the talk left for now" : "");

    public void Clear()
    {
        _due = null;
        _said = null;
        _made = 0;
        _attempts = 0;
        _given = false;
        _next = DateTime.UnixEpoch;
    }

    public void Tick()
    {
        if (DateTime.UtcNow < _next)
            return;
        _next = DateTime.UtcNow + TimeSpan.FromSeconds(2);
        Look();
    }

    // The camp looked over: the player on the caravan's tile, Verren in it, a talk of his due and unmade - the
    // trigger's own counts and marks asked of the game itself, so what's due here is due there too.
    private void Look()
    {
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || Rooms.IsChanging)
        {
            Reset();
            return;
        }
        // (The caravan's place, as the trigger reads it: none while the player stands off the camp's tile.)
        int x = Game.CallScript("scr_caravanPositionGetX", default).AsInt;
        int y = Game.CallScript("scr_caravanPositionGetY", default).AsInt;
        if (x == -1 || y == -1 || Game.Global["playerGridX"].AsInt != x
            || Game.Global["playerGridY"].AsInt != y || !Gm.InstanceExists(GameObjectId.o_verren_brynn))
        {
            Reset();
            return;
        }
        // (The trigger's counts and marks: four upgrades open for the first talk, ten with the pigeon and the
        // network open for the second; the conversation's marks - what a talk's telling sets - said by the game.)
        int count = Game.CallScript("scr_caravanUpgradeCountOpen", default, true).AsInt;
        bool a00 = Game.CallScript("scr_dialogue_complete", default, "verrenCommA00").AsBool;
        bool b00 = Game.CallScript("scr_dialogue_complete", default, "verrenCommB00").AsBool;
        bool pigeon = Game.CallScript("scr_caravanUpgradeIsOpen", default, "Pigeon").AsBool;
        bool network = Game.CallScript("scr_caravanUpgradeIsOpen", default, "Network").AsBool;
        // (The final upgrade's cutscene stands in the trigger's place of either talk - a quest's beat, left to
        // the game's own trigger.)
        bool final = Game.CallScript("scr_quest_get_active", default, "CaravanUpgrades").AsBool
            && Game.CallScript("scr_caravanUpgradeIsOpen", default, "Flagpole").AsBool
            && Game.CallScript("scr_quest_get_progress", default, "CaravanUpgrades", "CaravanUpgrades_Upgrade").AsReal <= 0
            && !Game.CallScript("scr_dialogue_complete", default, "upgradeVerren06").AsBool;
        string? target = final ? null
            : count >= 4 && !a00 ? "verren_comm1"
            : count >= 10 && !b00 && pigeon && network ? "verren_comm2"
            : null;
        _due = target;
        bool telling = target != null
            && Game.CallScript("scr_dialogue_is_first_talk", default, target).AsBool;
        Instance controller = Gm.InstanceExists(GameObjectId.o_cutscene_controller)
            ? Game.CallBuiltin("instance_find", (int)GameObjectId.o_cutscene_controller, 0).AsInstance
            : default;
        // (The camp's state said once a stay: while the first talk's mark is off, or while a talk is due - what's
        // there and what's not, so a talk found due or missing can be seen.)
        string? said = target != null ? target : !a00 ? "state" : null;
        if (said != _said)
        {
            _said = said;
            _attempts = 0;
            _given = false;
            if (said != null)
                _context.Log($"Verren's caravan talk, the camp looked over: {(target ?? "none")} due, {count}"
                    + $" upgrades open, the marks A00 {On(a00)}, B00 {On(b00)}, the pigeon {On(pigeon)}, the"
                    + $" network {On(network)}, the telling {On(telling)}, the game's walk controller"
                    + $"{(controller.Exists ? $" there, its walk mark {On(controller.Get("canDoCaravanUpgradesVerrenWalkCutscene").AsBool)}" : " never made")}"
                    + $", the purchase's key {Game.Global["caravanUpgradeKeyLast"].AsString}, the walk"
                    + $" {On(Gm.InstanceExists(GameObjectId.o_CaravanUpgrades_VerrenWalk_controller))}, a dialogue"
                    + $" {On(Gm.InstanceExists(GameObjectId.o_dialogue))}, a cutscene"
                    + $" {On(CutsceneGuard.MarkedCutscene())}"
                    + (final ? " - the final upgrade's cutscene stands between, left to the game's own trigger" : ""));
        }
        // (The trigger's own gates, asked here: the telling unmarked - a talk once told isn't told again - and no
        // walk under way, no dialogue or cutscene for the talk's start at the walk's end to be refused by.)
        if (target == null || !telling
            || Gm.InstanceExists(GameObjectId.o_CaravanUpgrades_VerrenWalk_controller)
            || Gm.InstanceExists(GameObjectId.o_dialogue) || CutsceneGuard.MarkedCutscene())
            return;
        if (_attempts >= Attempts)
        {
            if (!_given)
            {
                _given = true;
                _context.Log($"Verren's {target} talk was made {_attempts} times and never took - left for now,"
                    + " till the camp is left and reached again");
            }
            return;
        }
        // (The game's own walk mark put off first, as the game's trigger puts it off: the walk's end stops the
        // cutscene and the stop runs the trigger again - with the mark still on, a talk refused there would have
        // a second walk made after it, and a third.)
        if (controller.Exists)
            controller.Set("canDoCaravanUpgradesVerrenWalkCutscene", false);
        // (The walk, as the trigger makes it: Verren walking to the player, the talk starting as its end does.)
        Instance walk = Game.CallBuiltin("instance_create_depth", 0, 0, 0,
            (int)GameObjectId.o_CaravanUpgrades_VerrenWalk_controller).AsInstance;
        walk.Set("dialog_id", target);
        _attempts++;
        _made++;
        _next = DateTime.UtcNow + TimeSpan.FromSeconds(5);
        _context.Log($"Verren's walk is made for {target} ({_attempts} of {Attempts} this stay) - the talk to"
            + " follow as the game's own cutscene tells it");
    }

    // Where a stay ends: what's due and what's been said of it start over.
    private void Reset()
    {
        _due = null;
        _said = null;
        _attempts = 0;
        _given = false;
    }

    private static string On(bool on) => on ? "on" : "off";
}