using System;
using StoneForge;

// The game scripts a dungeon floor's rebuild turns on (the patcher makes them hookable - FlagGet and
// SpawnersExecute are declared here; FlagSet, FlagUnset and FlagsReset QuestSync declared already, the
// assembly's declarations being one set).
[assembly: HookScript(nameof(Scripts.scr_locationRoomPresetFlagGet))]
[assembly: HookScript(nameof(Scripts.scr_locationRoomPresetSpawnersExecute))]

namespace StoneshardMP.Features.World;

// A trace of a dungeon floor's rebuild, and of the states it's built from - said to the log because a
// floor a party cleared coming back with foes is a question of which state each game built its floor
// from, and when a state went astray or stale:
// - the rebuild gate (scr_locationRoomPresetFlagGet, flag 1 - whether the floor's enemies spawn afresh):
//   said with what the game's own saved state for that floor holds (none, or its flags and whether it has
//   entities), so a gate that opens says why it did;
// - the enemy spawner itself (scr_locationRoomPresetSpawnersExecute, 1332): said when it runs, so a
//   rebuild that spawned is seen as it happens;
// - a floor's flag 1 set or unset, and every flag cleared (FlagSet, FlagUnset, FlagsReset - the scripts
//   QuestSync shares between the games): said on a dungeon floor, so a flag opened by anyone's hand is
//   seen being opened;
// - and what each game saves as it leaves a floor, and what it takes in of another's (WorldSync's
//   LocationSaved, SharedWorld's LocationStore - said there, with the sendings and the refusals).
// Each game says its own - each keeps its own saves - so the bridge logs of the games in a party, read
// together, show where the states diverged. Pure watching: every call runs on as the game made it.
public sealed class DungeonTrace
{
    private readonly ModContext _context;

    public DungeonTrace(ModContext context)
    {
        _context = context;
        Hook(Scripts.scr_locationRoomPresetFlagGet, FlagGet);
        Hook(Scripts.scr_locationRoomPresetSpawnersExecute, SpawnersExecute);
        Hook(Scripts.scr_locationRoomPresetFlagSet, FlagSet);
        Hook(Scripts.scr_locationRoomPresetFlagUnset, FlagUnset);
        Hook(Scripts.scr_locationRoomPresetFlagsReset, FlagsReset);
    }

    // (A hook on a script the game data won't take - not among the hookable ones: said of, and the rest of
    // the trace goes on without it.)
    private void Hook(Script script, Func<ScriptCall, bool> handler)
    {
        try
        {
            script.Before(_context, handler);
        }
        catch (Exception e)
        {
            _context.Log($"Dungeon trace: {script.Name} not hooked - {e.Message}");
        }
    }

    // The rebuild gate: (location, room, preset, the flag, the default where no state is saved). Flag 1 on
    // a dungeon floor is the one that decides its enemies - said with the game's saved state for the floor
    // and the game's own answer to it (its own version run, hooks skipped, the answer kept as the call's).
    private bool FlagGet(ScriptCall call)
    {
        if (call.Args.Length < 5 || call.Args[3].AsInt != 1 || !DungeonRoom(call.Args[1]))
            return false;
        GmValue answer = Scripts.scr_locationRoomPresetFlagGet.CallOriginal(call);
        _context.Log($"Dungeon floor {call.Args[1].AsString}: rebuild gate (flag 1) - {State(call)} - the game's answer: {answer.AsBool}");
        call.Result = answer;
        return true;
    }

    // The enemy spawner (1332, the floor's foes): said when it runs - this game's floor spawns them afresh.
    private bool SpawnersExecute(ScriptCall call)
    {
        if (call.Args.Length > 0 && call.Args[0].AsInt == 1332 && Gm.InstanceExists(GameObjectId.o_dungeon_controller))
            _context.Log($"Dungeon floor {Game.CallScript("scr_locationRoomGenerateTag", default).AsString}: the enemy spawner ran - foes spawn afresh here");
        return false;
    }

    // Flag 1 set (the gate opens - the floor spawns afresh by flag) or unset, on a dungeon floor. (What's
    // set is ORed into the flags; the ones that include flag 1 are said of.)
    private bool FlagSet(ScriptCall call)
    {
        if (call.Args.Length >= 4 && (call.Args[3].AsInt & 1) != 0 && DungeonRoom(call.Args[1]))
            _context.Log($"Dungeon floor {call.Args[1].AsString}: flag 1 set - the floor spawns afresh by flag");
        return false;
    }

    private bool FlagUnset(ScriptCall call)
    {
        if (call.Args.Length >= 4 && (call.Args[3].AsInt & 1) != 0 && DungeonRoom(call.Args[1]))
            _context.Log($"Dungeon floor {call.Args[1].AsString}: flag 1 unset");
        return false;
    }

    // Every flag of a dungeon floor's cleared (the reset the game runs where a place respawns, and the
    // world's word): said of, for it leaves the gate's flag as it finds it.
    private bool FlagsReset(ScriptCall call)
    {
        if (call.Args.Length >= 3 && DungeonRoom(call.Args[1]))
            _context.Log($"Dungeon floor {call.Args[1].AsString}: every flag cleared");
        return false;
    }

    // What the game's own saved state holds for the floor the gate asks of - none at all, or its flags and
    // whether it has entities saved.
    private string State(ScriptCall call)
    {
        if (!Locations.Available || Locations.Get(call.Args[0].AsString) is not { } location
            || location.Room(call.Args[1]) is not { } room || room.Preset(call.Args[2]) is not { } preset)
            return "no saved state for this floor";
        return $"saved state: flags {(int)preset.Flags}, {(preset.HasSaveData ? "entities saved" : "no entities saved")}";
    }

    private static bool DungeonRoom(GmValue room) => room.Kind == GmKind.String && room.AsString.StartsWith("r_dungeon", StringComparison.Ordinal);
}
