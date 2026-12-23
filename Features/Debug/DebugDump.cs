using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Clock;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Debug;

// Diagnostics: Ctrl+Shift+D writes what's around the player (Nearby) with this game's role, place and clock to
// %LOCALAPPDATA%\StoneShard\stoneshardmp-dump-<role>-<process>.txt - one file per game, so two games on one PC can be
// compared side by side. And the dev tools' button writes what the player carries (WriteInventory) - each item and its
// whole data map - to stoneshardmp-inventory-<role>-<process>.txt beside it.
public sealed class DebugDump
{
    // (Every instance within this many cells of the player.)
    private const int Radius = 12;

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaUnits _areaUnits;

    public DebugDump(ModContext context, Session session, AreaUnits areaUnits)
    {
        _context = context;
        _session = session;
        _areaUnits = areaUnits;
    }

    public void Tick()
    {
        if (Keyboard.Down(Keyboard.Control) && Keyboard.Down(Keyboard.Shift) && Keyboard.Pressed('D') && Gm.InGame)
            Write();
    }

    /// <summary>The dump, written now (the dev tools' button, or Ctrl+Shift+D).</summary>
    public void Write()
    {
        try
        {
            string role = Role();
            var state = OurPlayer.State();
            var items = GroundItems.All();
            string folder = Folder();
            string file = Path.Combine(folder, $"stoneshardmp-dump-{role}-{Environment.ProcessId}.txt");
            File.WriteAllText(file, $"{DateTime.Now:HH:mm:ss} {role} place={state?.Place} cell={state?.CellX},{state?.CellY} clock={GameClock.Snapshot()}"
                + $" busy={Game.IsBusy}\n{Input()}\n{Evs()}\nground items: {items.Count} ({items.Count(i => i.Instance.IsCulled)} off screen)\n"
                + Timings()
                + string.Join("\n", Nearby().OrderBy(line => line, StringComparer.Ordinal)) + "\n");
            _context.Log("Dump written: " + file);
            DecodeCheck(folder);
        }
        catch (Exception e)
        {
            _context.Log("Dump failed: " + e.Message);
        }
    }

    /// <summary>What the player carries now - worn and in hand, as the game's save counts them (scr_save_item) - each
    /// item's name and state and its whole data map as the game writes it, to
    /// %LOCALAPPDATA%\StoneShard\stoneshardmp-inventory-<role>-<process>.txt, written now (the dev tools' button). A
    /// look at the items' own data - the numbers and values a save, or another game's word, carries - without digging
    /// through a save.</summary>
    public void WriteInventory()
    {
        try
        {
            Instance owner = Inventory.Owner;
            if (owner.IsNone)
            {
                _context.Log("Inventory dump: no game (no inventory to dump)");
                return;
            }
            var state = OurPlayer.State();
            string role = Role();
            var lines = new List<string> { $"{DateTime.Now:HH:mm:ss} {role} place={state?.Place} cell={state?.CellX},{state?.CellY}" };
            int count = 0;
            // (o_inv_slot and its kinds - a weapon, a consumable - as the game's own save walks them, what the player's
            // inventory owns. Read off the instances rather than Inventory.Items to keep each item's whole data map.)
            foreach (Instance item in Instances.All(GameObjectId.o_inv_slot))
            {
                if (!Instance.Of(item.Get("owner")).Persist().Equals(owner.Persist()) || item.Get("data").AsDsMap is not { } data)
                    continue;
                lines.Add(ItemLine(++count, item, data));
            }
            lines.Insert(1, $"items: {count}");
            string file = Path.Combine(Folder(), $"stoneshardmp-inventory-{role}-{Environment.ProcessId}.txt");
            File.WriteAllText(file, string.Join("\n", lines) + "\n");
            _context.Log($"Inventory dump written: {file} ({count} item(s))");
        }
        catch (Exception e)
        {
            _context.Log($"Inventory dump failed: {e.Message}");
        }
    }

    // One item: its name (its data's idName, or its object's), what it is and how it's kept - worn or carried, its
    // stack, its cell's index, its charge - and its whole data map as the game writes it (json_encode): nested maps and
    // lists as objects and arrays, a number held by number alone as the number it is.
    private static string ItemLine(int index, Instance item, DsMap data)
    {
        int obj = item.Get("object_index").AsInt;
        string objName = Gm.ObjectGetName(obj);
        GmValue idName = data["idName"];
        string name = idName.Kind == GmKind.String && idName.AsString.Length > 0 ? idName.AsString : objName;
        string where = item.Get("equipped").AsBool ? "worn" : "carried";
        string stack = item.Get("stack") is { Kind: GmKind.Real } s && s.AsReal > 0 ? $" x{(int)s.AsReal}" : "";
        string idx = item.Get("i_index") is { Kind: GmKind.Real } i ? $" idx={(int)i.AsReal}" : "";
        string charge = item.Get("charge") is { Kind: GmKind.Real } c && c.AsReal != 0 ? $" charge={(int)c.AsReal}" : "";
        return $"[{index}] {name}  obj={objName}  {where}{stack}{idx}{charge}\n  data: {data.ToJson()}";
    }

    private string Role() => _session.Mode switch
    {
        Session.SessionMode.Host => "host",
        Session.SessionMode.Client => $"client{_session.Slot}",
        _ => "solo",
    };

    private static string Folder()
    {
        string folder = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "StoneShard");
        Directory.CreateDirectory(folder);
        return folder;
    }

    // Every instance within Radius cells of the player - object, cell, sprite and frame, visible, depth, and for units
    // their state and animation flags, and whether they're the host's (AreaUnits) - one line each.
    private string[] Nearby()
    {
        if (OurPlayer.Instance is not { IsNone: false } player)
            return Array.Empty<string>();
        double px = player.Get("x").AsReal, py = player.Get("y").AsReal;
        int unit = Gm.AssetGetIndex("o_unit");
        // (-3: GameMaker's all.)
        return Instances.All(-3).Select(instance =>
        {
            double x = instance.Get("x").AsReal, y = instance.Get("y").AsReal;
            if (Math.Sqrt(Math.Pow(x - px, 2) + Math.Pow(y - py, 2)) > Radius * Cell.Size)
                return null;
            int obj = instance.Get("object_index").AsInt;
            string line = $"{Gm.ObjectGetName(obj)} @{Cell.At(x, y)} spr={SpriteName(instance.Get("sprite_index"))}"
                + $"#{Math.Floor(instance.Get("image_index").AsReal)} vis={instance.Get("visible").AsBool} depth={instance.Get("depth")}";
            if (Gm.ObjectIsAncestor(obj, unit))
                line += $" state={Text(instance.Get("state"))} is_life={Text(instance.Get("is_life"))} spr_render={SpriteName(instance.Get("spr"))}"
                    + $" ai={Text(instance.Get("ai_is_on"))} owners={_areaUnits.IsOwners(instance)}";
            return line;
        }).OfType<string>().ToArray();
    }

    // The profiler's last second, every part of every mod (the overlay shows ten a mod), while it's on (Ctrl+Shift+P):
    // average and worst ms per frame, and runs per frame. Per run: the average over the runs.
    private static string Timings()
    {
        if (!Profiler.Visible || Profiler.Timings.Count == 0)
            return "";
        var lines = Profiler.Timings.Select(t => $"  {t.Mod} {(t.Section ? "- " : "")}{t.Name}: {t.Average:0.000} ms/frame, worst {t.Worst:0.000} ms,"
            + $" {t.CallsPerFrame:0.###} runs/frame, {(t.CallsPerFrame > 0 ? t.Average / t.CallsPerFrame : 0):0.000} ms/run");
        return $"profiler ({Profiler.Fps:0} fps, worst frame {Profiler.WorstFrameMs:0} ms):\n{string.Join("\n", lines)}\n";
    }

    // Where the character sheet's dodge comes from: the live EVS and the sheet's own reading of it (rounded, with
    // magalomania), the character's base (bEVS in characterDataMap - a "-" when the save never had the key, which
    // the load path doesn't backfill), the buffs' merged share (buffer_buff_data, what scr_buff_param reads) and
    // the agility bonus the formula adds (scr_atr_calc: five a threshold over 15, 20, 25 and 30). Then every EVS
    // source the game recorded for its last recalculation - which state or item puts the dodge where it is.
    private static string Evs()
    {
        try
        {
            Instance player = OurPlayer.Instance;
            if (player.IsNone)
                return "evs: no player";
            double evs = player.Get("EVS").AsReal;
            GmValue mania = Game.Global["magalomania_value"];
            double maniaValue = mania.IsUndefined ? 0 : mania.AsReal;
            string bEvs = Game.Global["characterDataMap"].AsDsMap is { Exists: true } character && character.Has("bEVS")
                ? Text(character["bEVS"])
                : "-";
            string buffEvs = player.Get("buffer_buff_data").AsDsMap is { Exists: true } buffer && buffer.Has("EVS")
                ? Text(buffer["EVS"])
                : "-";
            double agl = player.Get("AGL").AsReal;
            int bonus = (agl >= 15 ? 1 : 0) + (agl >= 20 ? 1 : 0) + (agl >= 25 ? 1 : 0) + (agl >= 30 ? 1 : 0);
            return $"evs: EVS={evs:0.###} sheet={Math.Round(evs + maniaValue, MidpointRounding.AwayFromZero):0}"
                + $" bEVS={bEvs} buffEVS={buffEvs} magalomania={maniaValue:0.###} AGL={agl:0.###} aglBonus={bonus} (x5 each)"
                + $" sources:{Sources(player.Get("buffer_buff_list"))}";
        }
        catch (Exception e)
        {
            return "evs: read failed - " + e.Message;
        }
    }

    // The EVS quadruples of the game's own source list (buffer_buff_list - what scr_add_atr_source fills: attribute,
    // value, kind, source name; buffs, attitudes, passives, perks and gear alike), as "name value (kind)": the kind
    // is -4 for gear and a buff's duration for the rest. The list is from the last recalculation - the same one that
    // set the EVS above.
    private static string Sources(GmValue list)
    {
        if (list.IsUndefined)
            return " none";
        int size = (int)Game.CallBuiltin("ds_list_size", list).AsReal;
        var found = new List<string>();
        for (int i = 0; i + 3 < size; i += 4)
        {
            if (Game.CallBuiltin("ds_list_find_value", list, i).AsString != "EVS")
                continue;
            string name = Game.CallBuiltin("ds_list_find_value", list, i + 3).AsString;
            string value = Text(Game.CallBuiltin("ds_list_find_value", list, i + 1));
            string kind = Text(Game.CallBuiltin("ds_list_find_value", list, i + 2));
            found.Add($"{name} {value} ({kind})");
        }
        return found.Count == 0 ? " none" : " " + string.Join(", ", found);
    }

    // A host's world that didn't read here (JoinManager kept it): the game's json_decode tried on it whole, without
    // System.Text.Json's escaping, and section by section - which part the game can't read, to the log.
    private void DecodeCheck(string folder)
    {
        string file = Path.Combine(folder, "stoneshardmp-unreadable-world.json");
        if (!File.Exists(file))
            return;
        string json = File.ReadAllText(file);
        string Try(string text)
        {
            GmValue made = Game.CallBuiltin("json_decode", text);
            if (made.AsDsMap is { } map)
            {
                int count = map.Count;
                map.Destroy();
                return $"a map of {count}";
            }
            return $"not a map ({made.Kind} {made})";
        }
        _context.Log($"Decode check of the kept world ({json.Length} characters): whole - {Try(json)}");
        if (System.Text.Json.Nodes.JsonNode.Parse(json) is not System.Text.Json.Nodes.JsonObject world)
            return;
        var relaxed = new System.Text.Json.JsonSerializerOptions { Encoder = System.Text.Encodings.Web.JavaScriptEncoder.UnsafeRelaxedJsonEscaping };
        _context.Log($"Decode check: unescaped - {Try(world.ToJsonString(relaxed))}");
        foreach (var (name, section) in world)
            _context.Log($"Decode check: {name} - {Try(new System.Text.Json.Nodes.JsonObject { [name] = section?.DeepClone() }.ToJsonString())}");
    }

    // What decides whether the player can act and the game shows its cursor and path: scr_is_cutscene's three
    // conditions (the cutscene controller, the UI hidden, the screen faded), a room change, a dialogue, the player's own
    // locks, and the world clock's input phase.
    private static string Input()
    {
        string Of(GameObjectId obj, string variable)
        {
            var all = Instances.All(obj);
            return all.Count == 0 ? "none" : string.Join(",", all.Select(i => $"{variable}={Text(i.Get(variable))}"));
        }
        Instance player = OurPlayer.Instance;
        // (The cutscene read without the script call that crashed - crash #4.)
        return $"input: cutscene={CutsceneGuard.MarkedCutscene()} cutscene_controller[{Of(GameObjectId.o_cutscene_controller, "cutscene_on")}]"
            + $" gui_no_click[{Of(GameObjectId.o_gui_no_click, "show_ui")}] black_overlay={Instances.All(GameObjectId.o_black_overlay).Count}"
            + $" room_changer={Rooms.IsChanging} dialogue={Gm.InstanceExists(GameObjectId.o_dialogue)}"
            + $" lock_movement={Text(player.Get("lock_movement"))} is_moving={Text(player.Get("is_moving"))}"
            + $" alarm1={player.Alarm[1]} alarm4={player.Alarm[4]} input_phase={Text(Game.Global["mp_world_input_phase"])}"
            // (StoneForge's hold on the game's input: its typing flag - hotkeys and key-bound clicks off - and the
            // invisible blocker it puts over mod UI under the mouse.)
            + $" stonemod_typing={Text(Game.Global["stonemod_typing"])} blocker[{Blocker()}]"
            + $" mouse_gui={Text(Game.Global["guiMouseX"])},{Text(Game.Global["guiMouseY"])}";
    }

    private static string Blocker()
    {
        int obj = Gm.AssetGetIndex("o_stonemod_blocker");
        if (obj < 0)
            return "no object";
        var all = Instances.All(obj);
        return all.Count == 0 ? "none" : string.Join(",", all.Select(b =>
            $"{Text(b.Get("x"))},{Text(b.Get("y"))} x{Text(b.Get("image_xscale"))} y{Text(b.Get("image_yscale"))}"));
    }

    private static string Text(GmValue value) => value.IsUndefined ? "-" : value.AsString;

    private static string SpriteName(GmValue sprite)
        => sprite.Kind == GmKind.Real && Draw.SpriteName(sprite.AsInt) is { Length: > 0 } name ? name : "-";
}
