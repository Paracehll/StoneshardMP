using System;
using StoneForge;

namespace StoneshardMP.Features.Areas;

// AreaUnits removes units before the room tears down their skills. Keep the
// scheduling part of o_NPC_Other_5 while its targets and village data still exist.
internal sealed class NpcFloorTransfers
{
    private const int MaxDelay = 10;
    private readonly ModContext _context;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    private bool _pending;

    internal NpcFloorTransfers(ModContext context, AreaOwnership ownership, Func<bool> inSharedWorld)
    {
        _context = context;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        Rooms.OnEntered(context, _ => _pending = true);
        Rooms.OnLeaving(context, _ => _pending = false);
        ownership.Changed += (was, _) =>
        {
            if (was == AreaRole.Follower)
                _pending = true;
        };
    }

    private bool RunsHere => _ownership.Role != AreaRole.Follower && _inSharedWorld();

    internal void BeforeRemoval(Instance unit)
    {
        if (!RunsHere || !unit.Get("is_o_NPC_ancestor").AsBool)
            return;
        using GmArray? targets = unit.Get("target_array").AsArray;
        if (targets == null || targets.Length < 4 || Data(unit) is not { } data)
            return;

        if (unit.Get("state").AsString == "transition" && unit.Get("new_room_turns") is { Kind: GmKind.Real } turns)
            data["new_room_turns"] = turns;

        // Only the copy on the current floor supplies distance. A hidden copy
        // on another floor is at x=10000 and must keep its remaining countdown.
        if (data["current_floor"].AsString != unit.Get("myfloor_counter").AsString || unit.Get("image_yscale").AsReal == 0)
            return;
        Instance target = Instance.Of(targets[3]);
        if (!Instance.Of(targets[0]).Exists || !target.Exists)
            return;
        string next = data["next_floor"].AsString;
        int count = targets.Length;
        for (int i = 0; i < count; i++)
        {
            Instance door = Instance.Of(targets[i]);
            if (door.Exists && door.Get("image_index").AsReal == 1 && door.Get("target_tag").AsString == next)
            {
                target = door;
                break;
            }
        }
        if (Game.CallScript("scr_tile_distance", unit, unit.Id, target.Id) is { Kind: GmKind.Real } distance)
            data["transfer_delay"] = Math.Clamp(distance.AsInt, 1, MaxDelay);
    }

    // Older saves can have hundreds of turns banked. o_fastTurnController adds
    // up to 40 temporary turns on entry, so wait for catch-up to finish and the
    // player to exist before checking for an overdue return, once per room.
    internal void Tick()
    {
        if (!_pending || !RunsHere || !Gm.InGame || Rooms.IsChanging
            || Gm.InstanceExists(GameObjectId.o_fastTurnController))
            return;
        _pending = false;
        Instance clock = Game.CallBuiltin("instance_find", (int)GameObjectId.o_time_controller, 0);
        if (clock.IsNone || clock.Get("time_period") is not { Kind: GmKind.Real, AsInt: >= 0 and <= 3 } period)
            return;
        foreach (Instance npc in Instances.All(GameObjectId.o_village_standing))
        {
            if (npc.Get("state").AsString != "transition" || npc.Get("image_yscale") is not { Kind: GmKind.Real, AsReal: 0 }
                || !npc.Get("ai_is_on").AsBool || !npc.Get("is_neutral").AsBool || npc.Get("is_dialog").AsBool
                || npc.Get("is_player_enemy").AsBool || Data(npc) is not { } data)
                continue;
            double delay = data["transfer_delay"].AsReal;
            string here = npc.Get("myfloor_counter").AsString;
            if (delay <= MaxDelay || data["current_floor"].AsString == here || data["next_floor"].AsString != here
                || npc.Get("myfloor_list").AsDsList is not { } floors || floors.Count <= period.AsInt
                || floors[period.AsInt].AsString != here)
                continue;
            using GmArray? targets = npc.Get("target_array").AsArray;
            if (targets == null || targets.Length < 4 || !Instance.Of(targets[period.AsInt]).Exists)
                continue;

            // The next village turn advances the floor. The game chooses a free
            // cell, restores visibility and walks to work on subsequent turns.
            data["transfer_delay"] = 0;
            _context.Log($"NPC {npc.Get("id_name").AsString}: expired an overdue {delay}-turn transfer to {here}.");
        }
    }

    private static DsMap? Data(Instance npc)
    {
        if (npc.Get("is_simple").AsBool || npc.Get("id_name") is not { Kind: GmKind.String, AsString.Length: > 0 }
            || npc.Get("myfloor_counter") is not { Kind: GmKind.String, AsString.Length: > 0 })
            return null;
        using GmArray? xy = npc.Get("village_xy").AsArray;
        if (xy == null || xy.Length < 2 || xy[0].Kind != GmKind.Real || xy[1].Kind != GmKind.Real
            || Game.CallScript("scr_npc_get_global_data", npc).AsDsMap is not { } data || data["is_quest"].AsBool
            || data["current_floor"].Kind != GmKind.String || data["next_floor"].Kind != GmKind.String
            || data["transfer_delay"].Kind != GmKind.Real)
            return null;
        return data;
    }
}
