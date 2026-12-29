using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;
using Line = StoneshardMP.Features.Dev.DevPanel.Line;
using DevAction = StoneshardMP.Features.Dev.DevPanel.Action;

namespace StoneshardMP.Features.Dev;

// StoneshardMP's dev tools - Ctrl+Shift+M opens a window at the right of the screen, on the menu and in the game,
// for anyone (a window of looks and tests, its actions' word is this game's alone). Its tabs:
// - Session: who's connected, their versions, pings, places, how fresh their state is; our slot and status.
// - Area: the place we're in - its owner, who follows, and each feature's state (what it's holding, waiting for).
// - Inspect: the unit under the mouse (or one pinned) - its object, cell, health, AI state, sync ids - and the ground
//   effects and items on its cell.
// - Net: what's sent and received - totals, the rate, the biggest packet types each way, the latest packets - and a
//   simulated delay on what we send, to try a slow connection.
// - Desync: compare our units with the other games' here (DesyncCheck), differences listed and marked on the map.
// - Log: what the dev tools and the desync check noted (DevLog).
// - Tools: the world overlay's parts (sync ids over units, the cell under the mouse, desync marks), the debug dump,
//   the inventory dump, starting the place's syncing over, teleporting (to the mouse, to a player), passing a turn,
//   clearing the place's player drops.
// Every tab has Copy: its lines to the clipboard, to paste somewhere.
public sealed class DevTools
{
    private static readonly string[] TabNames = { "Session", "Area", "Inspect", "Net", "Desync", "Log", "Tools" };
    private const int SessionTab = 0, AreaTab = 1, InspectTab = 2, NetTab = 3, DesyncTab = 4, LogTab = 5, ToolsTab = 6;
    private const int DelayStep = 50, DelayMax = 1000;
    private static readonly int Text = Draw.Rgb(225, 220, 205), Head = Draw.Rgb(214, 186, 120), Dim = Draw.Rgb(140, 132, 120),
        Good = Draw.Rgb(120, 200, 120), Warn = Draw.Rgb(220, 190, 90), Bad = Draw.Rgb(230, 90, 70);

    private readonly ModContext _context;
    private readonly DevHooks _hooks;
    private readonly DevPanel _panel;
    private readonly DesyncCheck _desync;
    private readonly DevOverlay _overlay;
    private Instance _pinned;

    public DevTools(ModContext context, DevHooks hooks)
    {
        _context = context;
        _hooks = hooks;
        _desync = new DesyncCheck(hooks.Session, hooks.Ownership, hooks.AreaUnits);
        _overlay = new DevOverlay(hooks.Ownership, hooks.AreaUnits, _desync);
        _panel = context.UI.Always.Add(new DevPanel(TabNames, Lines, Actions));
        DevLog.Echo = context.Log;
        // (The money check's capture - the caravan talk's pay option's gate - armed with the tools: every check made
        // with a dialogue window up is said to the log, what it saw of the gold and what it answered. A hook on a
        // script the game data doesn't make hookable throws at registration - said, not left to take the tools down.)
        try
        {
            new GoldCheckCapture(_context);
        }
        catch (Exception e)
        {
            DevLog.Add($"Gold capture: not armed - {e.Message}");
        }
        hooks.Session.On<StatusesClearPacket>((_, _) => WipeStatuses());
        hooks.Session.On<EnemiesClearPacket>((_, _) => WipeEnemies());
        context.DrawGui += () =>
        {
            if (_panel.Visible)
                _overlay.Render();
        };
    }

    public void Tick()
    {
        if (!(Keyboard.Down(Keyboard.Control) && Keyboard.Down(Keyboard.Shift) && Keyboard.Pressed('M')))
            return;
        _panel.Visible = !_panel.Visible;
        _panel.Open(_panel.Tab);
    }

    // ---- tabs ----

    private List<Line> Lines(int tab) => tab switch
    {
        SessionTab => SessionLines(),
        AreaTab => AreaLines(),
        InspectTab => InspectLines(),
        NetTab => NetLines(),
        DesyncTab => DesyncLines(),
        LogTab => DevLog.Recent.Select(l => new Line(l, Text)).DefaultIfEmpty(new Line("Nothing yet.", Dim)).ToList(),
        _ => ToolsLines(),
    };

    private List<DevAction> Actions(int tab)
    {
        var actions = new List<DevAction>();
        switch (tab)
        {
            case AreaTab:
                actions.Add(new("Resync area", Resync, "Drop what every feature holds for this place: each asks the owner again"));
                break;
            case InspectTab:
                actions.Add(new(_pinned.IsNone ? "Pin" : "Unpin", () => _pinned = _pinned.IsNone ? Mouse.Unit.Persist() : default,
                    "Keep showing the unit under the mouse now"));
                actions.Add(new("Teleport here", TeleportToMouse, "Move our player to the cell under the mouse (it must be free)"));
                break;
            case NetTab:
                var session = _hooks.Session;
                actions.Add(new($"Delay -{DelayStep}", () => SetDelay(session.SimulatedDelayMs - DelayStep)));
                actions.Add(new($"Delay +{DelayStep}", () => SetDelay(session.SimulatedDelayMs + DelayStep),
                    "Hold back everything we send this long - ask the others to set it too for a delay both ways"));
                actions.Add(new(NetStats.LogChatty ? "Hide chatty" : "Show chatty", () => NetStats.LogChatty = !NetStats.LogChatty,
                    "List player states, pings and unit rosters among the latest packets too"));
                actions.Add(new("Reset stats", NetStats.Reset));
                break;
            case DesyncTab:
                actions.Add(new("Run check", _desync.Run, "Ask the others here for their units and compare"));
                actions.Add(new(Toggle("Marks", _overlay.ShowFindings), () => _overlay.ShowFindings = !_overlay.ShowFindings,
                    "Mark the differences on the map (while this window's open)"));
                break;
            case LogTab:
                actions.Add(new("Clear", DevLog.Clear));
                break;
            case ToolsTab:
                actions.Add(new(Toggle("Sync ids", _overlay.ShowUnits), () => _overlay.ShowUnits = !_overlay.ShowUnits,
                    "Over each unit: its sync id - green the owner's, blue a bound copy, grey a copy the owner didn't send"));
                actions.Add(new(Toggle("Cell", _overlay.ShowCell), () => _overlay.ShowCell = !_overlay.ShowCell, "The cell under the mouse"));
                actions.Add(new("Write dump", () => { _hooks.Dump(); DevLog.Add("Dump written (see the log for where)"); },
                    "What's around us, to a file per game (Ctrl+Shift+D)"));
                actions.Add(new("Inventory dump", () => { _hooks.InventoryDump(); DevLog.Add("Inventory written (see the log for where)"); },
                    "What we carry - each item and its whole data - to a file per game"));
                actions.Add(new("Resync area", Resync, "Drop what every feature holds for this place: each asks the owner again"));
                actions.Add(new("Sync stash", () => { _hooks.SyncStash(); DevLog.Add("The caravan storage's word asked of the host anew"); },
                    "Ask the host's word of the caravan storage again and take it over - this game's snapshot of it made the host's (a client's ask; the host's word is its own)"));
                actions.Add(new("Caravan upgrades", CaravanUpgrades,
                    "Check Verren's caravan upgrades now - what's built, the shrines, and what's open for his talk (said to the log)"));
                actions.Add(new("Clear comm marks", ClearCommMarks,
                    "Take Verren's caravan talk's marks off - the two tellings (verrenCommA00, verrenCommB00), the two first-talk flags, and comm1's two A03 choice lines (the pay and the wait), which a taken talk's click leaves marked complete and the renderer skips as seen - so his comm1 and comm2 talks can be told again, the pay choice among them (a mark cleared here is cleared in every game, as any mark is)"));
                actions.Add(new("Gold audit", GoldAudit,
                    "Where the player's gold sits and what the caravan talk's pay check (1000 gold) makes of it - every gold stack and moneybag by its owner, and the check's answer, to the log (the pay option hides when the check's count of gold items parts from the gold the HUD shows)"));
                actions.Add(new("Repair fees", () => { _hooks.RepairFees(); DevLog.Add("The officials' fee quests repaired (see the log)"); },
                    "A save stuck at the officials' fees (A 'Fee' for the Official and its ruby and wine siblings) repaired: every fee quest the book has started but not complete set paid and complete, told to every game in the world. One press, in any one game, mends everyone"));
                actions.Add(new("Teleport here", TeleportToMouse, "Move our player to the cell under the mouse (it must be free)"));
                actions.Add(new("Pass a turn", () => { Turns.PassWorld(); DevLog.Add("Passed a world turn"); }, "One idle world turn, as a walked tile gives"));
                actions.Add(new("Clear statuses", ClearStatuses, "Take every status effect off every player, in every game (a wipe of the whole session)"));
                actions.Add(new("Clear enemies", ClearEnemies,
                    "Remove every enemy on this floor, in every game (a wipe of the whole session) - players' stand-ins and summons stay"));
                actions.Add(new("Clean drops", CleanDrops,
                    "Destroy every player's dropped item on this place's ground - what the place was made with, and what creatures left, stays (a follower's press reaches the owner's world too)"));
                foreach (var player in _hooks.Session.Players.OrderBy(p => p.Slot))
                    actions.Add(new($"To {Clip(player.Name, 10)}", () => TeleportTo(player), $"Teleport next to {player.Name} (same place only)"));
                break;
        }
        actions.Add(new("Copy", Copy, "This tab's lines to the clipboard"));
        return actions;
    }

    private static string Toggle(string name, bool on) => $"{name}: {(on ? "on" : "off")}";

    private static string Clip(string text, int length) => text.Length > length ? text[..(length - 1)] + "." : text;

    private List<Line> SessionLines()
    {
        var session = _hooks.Session;
        var lines = new List<Line>
        {
            new($"Mode {session.Mode}, slot {session.Slot}, protocol {Session.Protocol}, StoneshardMP {_context.Manifest.Version}", Head),
            new(session.Status, Text),
            new($"In the shared world: {_hooks.InSharedWorld()}   delay sim: {session.SimulatedDelayMs} ms", Text),
        };
        var ours = OurPlayer.State();
        lines.Add(new($"Us: {ours?.Place ?? "(no place)"} cell {ours?.CellX},{ours?.CellY}", Text));
        lines.Add(new("", Text));
        lines.Add(new($"Players ({session.Players.Count})", Head));
        long now = Environment.TickCount64;
        foreach (var player in session.Players.OrderBy(p => p.Slot))
        {
            var state = player.State;
            long age = player.StateAt > 0 ? now - player.StateAt : -1;
            bool samePlace = state?.Place != null && state.Place == ours?.Place;
            lines.Add(new($"#{player.Slot} {player.Name}  v{player.Version}  ping {player.Ping} ms  state {(age < 0 ? "none" : age + " ms ago")}",
                player.Version != _context.Manifest.Version ? Warn : age > 2000 ? Bad : Text));
            lines.Add(new($"    {state?.Place ?? "(no place)"} cell {state?.CellX},{state?.CellY}{(samePlace ? "  - here" : "")}", samePlace ? Good : Dim));
        }
        return lines;
    }

    private List<Line> AreaLines()
    {
        var ownership = _hooks.Ownership;
        var lines = new List<Line>
        {
            new($"Place: {ownership.Place ?? "(none)"}", Head),
            new($"Role: {ownership.Role}   owner: #{ownership.Owner}   followers: {string.Join(", ", ownership.Others.Select(s => "#" + s))}", Text),
            new("", Text),
        };
        foreach (var (name, state) in _hooks.Features)
        {
            string text;
            try { text = state(); }
            catch (Exception e) { text = "failed: " + e.Message; }
            lines.Add(new($"{name}: {text}", Text));
        }
        return lines;
    }

    private List<Line> InspectLines()
    {
        var lines = new List<Line>();
        if (!Gm.InGame)
            return new() { new("Not in the game.", Dim) };
        Instance unit = _pinned.Exists ? _pinned : Mouse.Unit;
        Cell cell = unit.Exists ? Cell.At(unit.Get("x").AsReal, unit.Get("y").AsReal) : Mouse.Cell;
        lines.Add(new($"Cell {cell}{(_pinned.Exists ? "  (pinned)" : "")}", Head));
        if (unit.Exists)
        {
            string name = Gm.ObjectGetName(unit.Get("object_index").AsInt);
            lines.Add(new($"{name}{(unit.Get("mp_slot").IsUndefined ? "" : $"  - player #{unit.Get("mp_slot").AsInt}'s stand-in")}", Text));
            var areaUnits = _hooks.AreaUnits;
            string ids = _hooks.Ownership.Role switch
            {
                AreaRole.Owner => $"sync id {areaUnits.SyncIdOf(unit)?.ToString() ?? "none"}",
                AreaRole.Follower => areaUnits.OwnerIdOf(unit) is { } id ? $"bound to the owner's {id}" : "not bound to any of the owner's",
                _ => "not shared",
            };
            lines.Add(new(ids, _hooks.Ownership.Role == AreaRole.Follower && areaUnits.OwnerIdOf(unit) == null ? Warn : Text));
            lines.Add(new($"HP {Value(unit, "HP")}/{Value(unit, "max_hp")}  state {Value(unit, "state")}  AI {Value(unit, "ai_is_on")}  neutral {Value(unit, "is_neutral")}", Text));
            lines.Add(new($"faction {Value(unit, "faction_key")}  target {Describe(Instance.Of(unit.Get("target")))}  last attacker {Describe(Instance.Of(unit.Get("last_attacker")))}", Text));
            lines.Add(new($"x {unit.Get("x").AsReal:0} y {unit.Get("y").AsReal:0}  culled {unit.IsCulled}  attack count {Value(unit, "attack_count")}/{Value(unit, "attack_tolerance")}", Dim));
        }
        else
            lines.Add(new("No unit here.", Dim));
        lines.Add(new("", Text));
        lines.Add(new("Ground effects and marks", Head));
        foreach (Instance mark in Instances.All(GameObjectId.c_tile_mark, includeCulled: true))
        {
            if (!mark.Exists || Cell.At(mark.Get("x").AsReal, mark.Get("y").AsReal) != cell)
                continue;
            lines.Add(new($"{Gm.ObjectGetName(mark.Get("object_index").AsInt)}  duration {Value(mark, "duration")}  ending {Value(mark, "is_execute")}  {Value(mark, "roomEntityType")}", Text));
        }
        lines.Add(new("Items on the ground", Head));
        foreach (var item in GroundItems.All().Where(i => Cell.At(i.X, i.Y) == cell))
            lines.Add(new($"{item.ObjectName}{(item.IsStatic ? " (placed with the location)" : "")}", Text));
        return lines;
    }

    private static string Value(Instance instance, string name)
    {
        GmValue value = instance.Get(name);
        return value.Kind switch
        {
            GmKind.Real => value.AsReal.ToString("0.##"),
            GmKind.String => value.AsString,
            _ when value.IsUndefined => "-",
            _ => value.ToString() ?? "?",
        };
    }

    private static string Describe(Instance instance)
        => instance.Exists ? Gm.ObjectGetName(instance.Get("object_index").AsInt) : "none";

    private List<Line> NetLines()
    {
        var lines = new List<Line>
        {
            new($"Sent {NetStats.PacketsOut} packets, {Kb(NetStats.BytesOut)}; received {NetStats.PacketsIn}, {Kb(NetStats.BytesIn)}", Head),
            new($"Last second: {Kb(NetStats.RateOut)}/s out, {Kb(NetStats.RateIn)}/s in   delay sim: {_hooks.Session.SimulatedDelayMs} ms",
                _hooks.Session.SimulatedDelayMs > 0 ? Warn : Text),
            new("", Text),
            new("Most sent (bytes)", Head),
        };
        lines.AddRange(NetStats.Top(NetStats.Out, 6).Select(t => new Line($"  {t.Type.Replace("Packet", "")}: {t.Counter.Count} x, {Kb(t.Counter.Bytes)}", Text)));
        lines.Add(new("Most received (bytes)", Head));
        lines.AddRange(NetStats.Top(NetStats.In, 6).Select(t => new Line($"  {t.Type.Replace("Packet", "")}: {t.Counter.Count} x, {Kb(t.Counter.Bytes)}", Text)));
        lines.Add(new($"Latest{(NetStats.LogChatty ? "" : " (not the chatty ones)")}", Head));
        lines.AddRange(NetStats.Recent.Take(60).Select(l => new Line("  " + l, Dim)));
        return lines;
    }

    private static string Kb(long bytes) => bytes < 1024 ? $"{bytes} B" : bytes < 1024 * 1024 ? $"{bytes / 1024.0:0.#} KB" : $"{bytes / 1048576.0:0.##} MB";

    private List<Line> DesyncLines()
    {
        var lines = new List<Line> { new(_desync.Status, Head) };
        if (_desync.Findings.Count == 0)
            lines.Add(new("No differences listed.", Dim));
        lines.AddRange(_desync.Findings.Select(f => new Line(f.Text, Bad)));
        lines.Add(new("", Text));
        lines.Add(new("Marks: red where ours is, orange where theirs is (20 s, while this window is open).", Dim));
        return lines;
    }

    private List<Line> ToolsLines() => new()
    {
        new("World overlay (while this window is open)", Head),
        new($"  {Toggle("Sync ids over units", _overlay.ShowUnits)}   {Toggle("cell under the mouse", _overlay.ShowCell)}   {Toggle("desync marks", _overlay.ShowFindings)}", Text),
        new("", Text),
        new("Write dump: what's around us to %LOCALAPPDATA%\\StoneShard\\stoneshardmp-dump-<role>-<pid>.txt", Text),
        new("Inventory dump: what we carry - each item and its whole data - to %LOCALAPPDATA%\\StoneShard\\stoneshardmp-inventory-<role>-<pid>.txt", Text),
        new("Resync area: every feature drops what it holds for this place and asks again.", Text),
        new("Teleport here: to the cell under the mouse. To <name>: next to that player, same place.", Text),
        new("Pass a turn: one idle world turn.", Text),
        new("Clean drops: every player's dropped item on this place's ground destroyed; the place's own, and what creatures left, stay.", Text),
        new("Clear enemies: every enemy on this floor removed, in every game (stand-ins and summons stay).", Text),
        new("Caravan upgrades: Verren's caravan upgrades checked now - what's built, the shrines, what's open for his talk (to the log).", Text),
        new("", Text),
        new("Hotkeys: Ctrl+Shift+M this window, Ctrl+Shift+D the dump, Ctrl+Shift+P StoneForge's profiler.", Dim),
    };

    // ---- actions ----

    private void Copy()
    {
        string text = $"[{TabNames[_panel.Tab]}] {DateTime.Now:HH:mm:ss}\n" + string.Join("\n", Lines(_panel.Tab).Select(l => l.Text));
        Game.CallBuiltin("clipboard_set_text", text);
        DevLog.Add($"Copied the {TabNames[_panel.Tab]} tab");
    }

    private void Resync()
    {
        _hooks.Resync();
        DevLog.Add($"Resynced {_hooks.Ownership.Place} ({_hooks.Ownership.Role})");
    }

    // Every player unit in this game - ours, and each other player's stand-in - with its statuses taken off: the
    // unit's own buffs destroyed (their Destroy events take them off its list and undo their stat changes), then
    // the game's states pointing at it (UnitEffects.RemoveAll). Sent to everyone: each game wipes its own, so one
    // press is the session's word, not one screen's.
    private void ClearStatuses()
    {
        _hooks.Session.Send(new StatusesClearPacket());
        WipeStatuses();
    }

    // The wipe itself, ours to run and the others' on the packet: the buffs first - a game's own removal of an
    // expired one is its destroy, the same path - then the states. What was wiped, said once.
    private void WipeStatuses()
    {
        int players = 0, effects = 0;
        void Wipe(Instance unit)
        {
            if (unit.IsNone || !unit.Exists)
                return;
            players++;
            foreach (var effect in UnitEffects.On(unit))
            {
                if (!effect.Instance.Exists)
                    continue;
                effects++;
                effect.Instance.Destroy();
            }
            UnitEffects.RemoveAll(unit);
        }
        Wipe(OurPlayer.Instance);
        foreach (RemotePlayer player in _hooks.Session.Players)
            Wipe(_hooks.Players.UnitOf(player.Slot));
        DevLog.Add($"Statuses cleared: {effects} effect(s) off {players} player unit(s)");
    }

    // Every enemy on this floor, in every game: sent to everyone, each game takes its own's out - the owner's
    // roster then has none of them, and its diffs take the followers' bound copies with it; the followers'
    // unbound ones (their own game's spawner's, hatched ones) go with the press. Players' stand-ins and
    // summons are not the floor's foes and stay. What the owner's press removes goes from every game, as
    // Clear statuses' does.
    private void ClearEnemies()
    {
        _hooks.Session.Send(new EnemiesClearPacket());
        WipeEnemies();
    }

    // The wipe itself, ours to run and the others' on the packet: every o_enemy gone, said once.
    private void WipeEnemies()
    {
        if (!Gm.InGame)
            return;
        int removed = 0;
        foreach (Instance enemy in Instances.All(GameObjectId.o_enemy, includeCulled: true))
        {
            if (!enemy.Exists || !enemy.Get("mp_slot").IsUndefined || !enemy.Get("mp_summon").IsUndefined)
                continue;
            removed++;
            enemy.Destroy();
        }
        DevLog.Add($"Enemies cleared: {removed} removed from this floor");
    }

    // Every marked - player's dropped - thing on this place's ground destroyed (ItemRetention's marks say which is
    // which; what the game made or a creature left is unmarked and stays). What goes here goes from the others'
    // worlds with it, as any loot that left.
    private void CleanDrops()
    {
        int cleared = _hooks.ForceCleanDrops();
        DevLog.Add(cleared > 0
            ? $"Cleaned {cleared} player-dropped item(s) from this place's ground"
            : "No player-dropped items on this place's ground");
    }

    // Verren's caravan upgrades checked now: what's built, the shrines, and what that leaves open for his talk. The
    // caravan's upgrade list is the host's, kept alike in every game (CaravanSync); read here whole, as it stands -
    // what's built doesn't depend on where we are, and the game's own is-open reads false everywhere on the world map.
    // (The talk's gates - the trigger's counts and marks, and the tellings' first-talk flags - said the same way
    // CaravanCommCutscene and the game's own trigger read them.)
    private void CaravanUpgrades()
    {
        if (!Gm.InGame)
        {
            DevLog.Add("Caravan upgrades: not in the game");
            return;
        }
        // (The caravan's upgrade list as it stands: what's built, each a key.)
        var built = new List<string>();
        if (Game.Global["caravanUpgradesList"].AsDsList is { Exists: true } upgrades)
            for (int i = 0; i < upgrades.Count; i++)
                if (upgrades[i].Kind == GmKind.String)
                    built.Add(upgrades[i].AsString);
        int basic = Game.Global["caravanUpgradesBasicList"].AsDsList is { Exists: true } basics ? basics.Count : 0;
        int open = Math.Max(0, built.Count - basic);
        // (Where the caravan is, and whether we're at it with Verren in it.)
        int cx = Game.CallScript("scr_caravanPositionGetX", default).AsInt;
        int cy = Game.CallScript("scr_caravanPositionGetY", default).AsInt;
        bool atCaravan = cx != -1 && cy != -1 && Game.Global["playerGridX"].AsInt == cx && Game.Global["playerGridY"].AsInt == cy;
        bool verren = Gm.InstanceExists(GameObjectId.o_verren_brynn);
        DevLog.Add($"Caravan upgrades ({_hooks.Session.Mode}, caravan at {(cx == -1 || cy == -1 ? "nowhere set" : cx + "," + cy)},"
            + $" we're {(atCaravan ? "at it" : "elsewhere")}, Verren {(verren ? "here" : "not here")}):");
        DevLog.Add($"  {built.Count} built, {open} non-basic: {(built.Count == 0 ? "none" : string.Join(", ", built))}");
        // (The shrines - the caravan's upgrades that stand as altars in the camp - and ours by race.)
        string race = Game.Global["characterDataMap"].AsDsMap is { Exists: true } data && data.Has("raceKey")
            ? data["raceKey"].AsString
            : "Human";
        string Built(string key) => built.Contains(key) ? "built" : "not built";
        DevLog.Add($"  shrines: human {Built("ShrineHuman")}, elf {Built("ShrineElf")}, dwarf {Built("ShrineDwarf")}"
            + $"; ours ({race}): {Built("Shrine" + race)}");
        // (What's open for Verren's talk - the trigger's own counts and marks, and the tellings' first-talk flags the
        // trigger and the watch ask of before a walk is made: a talk told is spent, and one whose telling's flag is
        // marked is passed by with its counts met - said as it stands, not a bare "not yet".)
        bool a00 = Game.CallScript("scr_dialogue_complete", default, "verrenCommA00").AsBool;
        bool b00 = Game.CallScript("scr_dialogue_complete", default, "verrenCommB00").AsBool;
        bool tell1 = Game.CallScript("scr_dialogue_is_first_talk", default, "verren_comm1").AsBool;
        bool tell2 = Game.CallScript("scr_dialogue_is_first_talk", default, "verren_comm2").AsBool;
        bool pigeon = built.Contains("Pigeon"), network = built.Contains("Network");
        DevLog.Add($"  Verren's talk: comm1 {Talk(open >= 4, a00, tell1, $"{open}/4 open")}; comm2"
            + $" {Talk(open >= 10 && pigeon && network, b00, tell2, $"{open}/10 open, pigeon {Built("Pigeon")}, network {Built("Network")}")}");
        // (The final upgrade's cutscene - the trigger's own four gates, listed one by one where it's not yet.)
        var missing = new List<string>();
        if (!Game.CallScript("scr_quest_get_active", default, "CaravanUpgrades").AsBool)
            missing.Add("the quest CaravanUpgrades isn't active");
        if (!built.Contains("Flagpole"))
            missing.Add("the Flagpole isn't built");
        double progress = Game.CallScript("scr_quest_get_progress", default, "CaravanUpgrades", "CaravanUpgrades_Upgrade").AsReal;
        if (progress > 0)
            missing.Add($"its upgrade task's progress {progress:0.##}, none left needed");
        if (Game.CallScript("scr_dialogue_complete", default, "upgradeVerren06").AsBool)
            missing.Add("its own mark (upgradeVerren06) is on - it's had its run");
        DevLog.Add("  the final upgrade's cutscene"
            + (missing.Count == 0 ? " stands between, left to the game's own trigger" : " not yet - " + string.Join("; ", missing)));
    }

    // One of Verren's talks' state, as the trigger and the watch read it: due when its counts are met and its telling
    // unmarked and unmade; told - spent for good - with its mark on; passed by with its counts met but its telling's
    // first-talk flag marked; or not yet, with what's still wanting.
    private static string Talk(bool enough, bool told, bool telling, string counts) => told
        ? "told - its mark's on, spent for good"
        : enough
            ? telling ? "due" : "its counts met, but its telling's first-talk flag is marked - passed by"
            : $"not yet ({counts})";

    // Verren's caravan talk's marks taken off: the two tellings' marks - what a talk's telling sets, and what the
    // hub's Communications branch and the trigger's counts ask of - the two tellings' first-talk flags, which the
    // trigger and the watch ask of before a walk is made, and comm1's two A03 choice lines, the pay
    // (verrenCommA03a_pc) and the wait (verrenCommA03b_pc). The click that takes a choice line marks it complete
    // (o_contract_button's own hand), and a complete Player line is skipped by the renderer as seen once a talk
    // holds more than one option - unless generic or technical - so the pay line, once taken, stays hidden on the
    // telling after though the gold is there and the builder offers it; the wait line is technical and the skip
    // can't take it, and is cleared all the same so the spent A03 choice is spent no more. So his comm1 and comm2
    // talks can be told again after a test has spent them. Each clear is a scr_dialogue_complete set, shared as any
    // mark is (QuestSync): one press, in any one game, is every game's. The watch picks the talk up on its next
    // look - two seconds - while we stand at the camp with Verren in it.
    private void ClearCommMarks()
    {
        if (!Gm.InGame)
        {
            DevLog.Add("Caravan talk marks: not in the game");
            return;
        }
        string[] keys = { "verrenCommA00", "verrenCommB00", "Dialogue_FirstTalk_verren_comm1", "Dialogue_FirstTalk_verren_comm2", "verrenCommA03a_pc", "verrenCommA03b_pc" };
        var on = new List<string>();
        foreach (string key in keys)
        {
            if (Game.CallScript("scr_dialogue_complete", default, key).AsBool)
                on.Add(key);
            Game.CallScript("scr_dialogue_complete", default, key, false);
        }
        DevLog.Add($"Verren's caravan talk marks: {on.Count} of {keys.Length} were on"
            + (on.Count == 0 ? "" : $" ({string.Join(", ", on)})")
            + $", all {keys.Length} set off"
            + (_hooks.InSharedWorld() ? " - as any mark is, told to every game in the world" : " - not in a shared world, this game's own"));
    }

    // Where the player's gold actually is, and what the caravan talk's pay check makes of it. The pay option's
    // condition (scr_dialogue_check_money 1000) counts gold items - loose o_inv_gold whose owner is the player's
    // inventory (or its quick-slot kind), and closed moneybags owned by the inventory or a container - and then puts
    // the HUD's caches back as they were; it does not read the gold the HUD shows (o_player.gold / all_money, the
    // last count's cache). When the two part company - gold packed in a bag or a pack the count doesn't read, an open
    // moneybag, or a cache left over from a count that isn't - the pay option hides though the HUD says 1000. This
    // says what the check sees now, and where every gold stack and moneybag sits and by whom it's owned, to the log.
    private void GoldAudit()
    {
        if (!Gm.InGame)
        {
            DevLog.Add("Gold audit: not in the game");
            return;
        }
        var looseByOwner = new Dictionary<string, int>();
        var bagByOwner = new Dictionary<string, int>();
        int looseTotal = 0, looseStacks = 0, bagTotal = 0, bags = 0, bagsOpen = 0;
        string walkError = "";
        try
        {
            // (-3: GameMaker's all - a gold stack or a bag is an instance wherever it sits, carried or packed.)
            foreach (Instance instance in Instances.All(-3))
            {
                string name = Gm.ObjectGetName(instance.Get("object_index").AsInt);
                if (name != "o_inv_gold" && !name.Contains("moneybag"))
                    continue;
                Instance owner = Instance.Of(instance.Get("owner"));
                string ownerName = owner.Exists ? Gm.ObjectGetName(owner.Get("object_index").AsInt) : "(no owner)";
                if (name == "o_inv_gold")
                {
                    int stack = instance.Get("stack") is { Kind: GmKind.Real } s ? (int)s.AsReal : 0;
                    looseTotal += stack;
                    looseStacks++;
                    looseByOwner[ownerName] = looseByOwner.GetValueOrDefault(ownerName) + stack;
                }
                else
                {
                    bags++;
                    if (instance.Get("is_open").AsBool)
                        bagsOpen++;
                    int stack = instance.Get("data").AsDsMap is { } data && data["Stack"].Kind == GmKind.Real ? (int)data["Stack"].AsReal : 0;
                    bagTotal += stack;
                    bagByOwner[ownerName] = bagByOwner.GetValueOrDefault(ownerName) + stack;
                }
            }
        }
        catch (Exception e)
        {
            walkError = e.Message;
        }
        double goldCache = 0, allMoney = 0;
        try
        {
            Instance player = OurPlayer.Instance;
            if (player.Exists)
            {
                goldCache = player.Get("gold").AsReal;
                allMoney = player.Get("all_money").AsReal;
            }
        }
        catch (Exception e)
        {
            walkError = walkError.Length > 0 ? walkError : e.Message;
        }
        string check;
        try
        {
            check = Game.CallScript("scr_dialogue_check_money", default, 1000).AsBool ? "yes" : "NO";
        }
        catch (Exception e)
        {
            check = "the check failed: " + e.Message;
        }
        DevLog.Add($"Gold audit: pay check (has 1000?) says {check}; HUD cache gold={goldCache}, all_money={allMoney}.");
        DevLog.Add($"  Loose gold: {looseStacks} stack(s), {looseTotal} total - by owner: {Owners(looseByOwner)}.");
        DevLog.Add($"  Moneybags: {bags} ({bagsOpen} open), {bagTotal} total - by owner: {Owners(bagByOwner)}.");
        if (walkError.Length > 0)
            DevLog.Add($"  (the walk hit an error: {walkError})");
        DevLog.Add("  The check counts loose gold owned by your inventory, and closed bags owned by it or a container - not open bags, not gold packed away.");
    }

    // Gold by owner, richest first, for the audit's line.
    private static string Owners(Dictionary<string, int> byOwner)
        => byOwner.Count == 0 ? "none" : string.Join(", ", byOwner.OrderByDescending(pair => pair.Value).Select(pair => $"{pair.Key}={pair.Value}"));

    private void SetDelay(int ms)
    {
        _hooks.Session.SimulatedDelayMs = Math.Clamp(ms, 0, DelayMax);
        DevLog.Add($"Simulated delay: {_hooks.Session.SimulatedDelayMs} ms on what we send");
    }

    private void TeleportToMouse() => Teleport(Mouse.Cell);

    private void TeleportTo(RemotePlayer player)
    {
        var theirs = player.State;
        if (theirs?.Place == null || theirs.Place != OurPlayer.Place)
        {
            DevLog.Add($"{player.Name} isn't here");
            return;
        }
        var at = new Cell(theirs.CellX, theirs.CellY);
        foreach (Cell cell in at.Neighbours)
            if (Free(cell))
            {
                Teleport(cell);
                return;
            }
        DevLog.Add($"No free cell next to {player.Name}");
    }

    private static bool Free(Cell cell) => cell.X >= 0 && cell.Y >= 0 && Units.At(cell).IsNone
        && Game.CallScript("scr_is_ground", default, cell.Center.X, cell.Center.Y).AsBool;

    private static void Teleport(Cell cell)
    {
        Instance player = StoneForge.Player.Instance;
        if (player.IsNone || !Gm.InGame)
            return;
        if (!Free(cell))
        {
            DevLog.Add($"Can't teleport to {cell}: not a free floor cell");
            return;
        }
        Game.CallScript("scr_invisible_teleport", player, cell.Center.X, cell.Center.Y);
        DevLog.Add($"Teleported to {cell}");
    }
}
