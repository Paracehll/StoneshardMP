using System;
using System.Collections.Generic;

namespace StoneshardMP.Features.Areas;

// The share applies to visible villagers. Transfers keep their turns outside the
// budget; combatants keep theirs even if they use up the entire budget.
internal static class NpcSimulationPolicy
{
    internal readonly record struct Candidate(int Id, bool PendingWork, int Distance);

    internal static bool Fighting(string state, bool hostile)
        => hostile || state is "attack" or "npc combat" or "flee";

    // myfloor_counter names the floor of this copy. S1 is the street; H, T
    // and C are the building floors used by the village room scripts.
    internal static bool Indoor(string floor)
        => floor is ['H' or 'T' or 'C', >= '1' and <= '9'];

    // Sort the active villagers to the front, returning the first index to pause.
    // All keys are snapshots: comparisons never need to call back into the game.
    internal static int SelectActive(List<Candidate> candidates, int fighting, double level)
    {
        int visible = candidates.Count + fighting;
        // The slider builds 30% as 0.1 + 2 * 0.1. Drop that floating-point
        // noise before rounding up, or 3 out of 10 would become 4.
        int available = Math.Max(0, (int)Math.Ceiling(visible * (decimal)level) - fighting);
        if (available > 0 && available < candidates.Count)
            candidates.Sort(static (a, b) =>
            {
                int order = b.PendingWork.CompareTo(a.PendingWork);
                if (order != 0)
                    return order;
                order = a.Distance.CompareTo(b.Distance);
                return order != 0 ? order : a.Id.CompareTo(b.Id);
            });
        return available;
    }
}
