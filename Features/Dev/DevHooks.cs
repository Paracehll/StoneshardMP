using System;
using System.Collections.Generic;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Dev;

// What the dev tools reach into: the session and the place's ownership and units, and from the rest of the mod - each
// feature's one-line state, starting the place's syncing over, and the dump.
public sealed class DevHooks
{
    public required Session Session { get; init; }
    public required AreaOwnership Ownership { get; init; }
    public required AreaUnits AreaUnits { get; init; }
    public required PlayerManager Players { get; init; }
    /// <summary>Each feature's state, a line each (the Area tab).</summary>
    public required IReadOnlyList<(string Name, Func<string> State)> Features { get; init; }
    /// <summary>Everything kept about the place we're in, dropped: each feature starts it over (asks the owner again).</summary>
    public required Action Resync { get; init; }
    /// <summary>The caravan storage's word asked of the host anew, and taken over: this game's snapshot of it made the host's.</summary>
    public required Action SyncStash { get; init; }

    /// <summary>A save stuck at the officials' paid fee step repaired (QuestSync): who's past each fee taken in at
    /// once, and every fee quest past its fee but not complete set complete.</summary>
    public required Action RepairFees { get; init; }
    /// <summary>The debug dump (Ctrl+Shift+D's), written now.</summary>
    public required Action Dump { get; init; }
    /// <summary>What the player carries - each item and its whole data map - written to a file of its own, now.</summary>
    public required Action InventoryDump { get; init; }
    /// <summary>Every player's dropped item on this place's ground destroyed now (what the place was made with,
    /// or a creature left, stays): how many went.</summary>
    public required Func<int> ForceCleanDrops { get; init; }
    /// <summary>Whether we're in the shared world (not on the menu, not alone).</summary>
    public required Func<bool> InSharedWorld { get; init; }
}
