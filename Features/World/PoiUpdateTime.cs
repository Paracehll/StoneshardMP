using System;
using StoneForge;

// The game scripts the host's rule replaces (the patcher makes them hookable).
[assembly: HookScript(nameof(Scripts.scr_locationGetTimeRespawnBase))]
[assembly: HookScript(nameof(Scripts.scr_locationGetTimeRespawnGrow))]
[assembly: HookScript(nameof(Scripts.scr_locationGetTimeRespawnContainersCrime))]

namespace StoneshardMP.Features.World;

// How long places take to respawn - the host's "POI update time" rule (ServerSettings), in days, -1 the game's
// own tables. The game stamps a place's tile as it's left (scr_locationTriggerLeave: baseRespawn, growRespawn
// and containersCrimeRespawn in the tile's timestamps), and asks as it's entered again
// (scr_locationTriggerEnter) how long its kind takes to come back: scr_locationGetTimeRespawnBase - a
// settlement 3 hours, a random encounter or the wild 7 to 14 days, a point of interest 4 to 28 by how wild it
// stands (one of the "Location" subtype's 4 to 8, another's 14 to 28); scr_locationGetTimeRespawnGrow - what
// grows back in a place, 10 to 20 days; scr_locationGetTimeRespawnContainersCrime - a settlement's container
// crimes, 240 hours (never elsewhere). The hours passed since the stamp is set against the word
// (scr_timeGetPassed), and the place respawns where the time is due. The rule's word takes the game's own
// wherever the game gives a time at all: N days for every place that respawns - settlements among them, their
// 3 hours the shortest of the tables - so the session's world updates at one pace, the host's; -1 (the
// default) leaves each table as the game has it, and 0 respawns a place the moment it's entered again. A
// place the game never respawns (a cave, a dungeon, a wilderness tile's container crimes) stays
// never-respawning at any N - the rule sets the length of a respawn, not one where there was none. What a
// respawn does is the game's own (the three scr_locationTriggerRespawn scripts), and the place's state as it
// leaves the respawn goes to the others as it always has, the respawn's own reset included (WorldSync.
// Respawned sends it the moment it happens).
public sealed class PoiUpdateTime
{
    private readonly Func<int> _days;

    public PoiUpdateTime(ModContext context, Func<int> days)
    {
        _days = days;
        // (A Before on each of the three: the game's own tables run only where the rule leaves them - the
        // rule's word, or no respawn at all, in place of them.)
        Scripts.scr_locationGetTimeRespawnBase.Before(context, RespawnBase);
        Scripts.scr_locationGetTimeRespawnGrow.Before(context, RespawnGrow);
        Scripts.scr_locationGetTimeRespawnContainersCrime.Before(context, RespawnContainers);
    }

    private bool RespawnBase(ScriptCall call) => Override(Scripts.scr_locationGetTimeRespawnBase, call);

    private bool RespawnGrow(ScriptCall call) => Override(Scripts.scr_locationGetTimeRespawnGrow, call);

    private bool RespawnContainers(ScriptCall call) => Override(Scripts.scr_locationGetTimeRespawnContainersCrime, call);

    // This tile's time as the rule or the game has it: false to run the game's own tables (the rule at -1, or
    // the game giving this tile no respawn time at all - the tables' word stands, -1 and all), the rule's N
    // days in hours where it takes the tile's time over.
    private bool Override(Script script, ScriptCall call)
    {
        int days = _days();
        if (days < 0)
            return false;
        // (The game's own word asked for, hooks skipped: where it gives the tile a time, the rule's does;
        // where it gives none, there's no respawn to lengthen, and the tables' -1 stands.)
        if (script.CallOriginal(call).AsInt < 0)
            return false;
        call.Result = days * 24;
        return true;
    }
}