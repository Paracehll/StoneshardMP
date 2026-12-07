using System.Collections.Generic;
using StoneForge;

namespace StoneshardMP.Features.World;

// The game's off-screen culling bookkeeping, from the mod's side (StoneForge's Culling is its own to call): taking a
// culled instance out of the culling controller's list as it's brought back. The controller keeps the instances it has
// taken off screen in its deactivatedInstancesList - with a cached count, deactivatedInstancesListSize, that its walk
// goes by - and its walk reads each listed instance's fields with no instance_exists check. An instance destroyed while
// it's still in that list leaves the walk reading one that's gone: the game stops (or worse, the VM reads freed memory
// - the crash reading a small offset we've seen). So an instance we wake that the controller had culled must leave the
// list as it goes, and one we destroy must have left it before - never wake it raw and destroy it.
internal static class CullingList
{
    // (GameMaker's ds_type_list.)
    private const int DsList = 2;

    /// <summary>Whether the controller has this instance culled (off screen, deactivated, in its list).</summary>
    public static bool Has(Instance instance)
        => !instance.IsNone && !instance.Exists && Listed(instance) >= 0;

    /// <summary>Brings a culled instance back: out of its culling controller's list - the cached count with it, or the
    /// controller would walk past the end of its list - and active. An instance that wasn't culled is left as it is.</summary>
    public static void Release(Instance instance)
    {
        if (instance.IsNone || instance.Exists)
            return;
        Instance wanted = instance.Persist();
        foreach (Instance controller in Controllers())
        {
            int at = Listed(controller, wanted);
            if (at < 0)
                continue;
            GmValue list = controller.Get("deactivatedInstancesList");
            Game.CallBuiltin("ds_list_delete", list, at);
            // (The controller's walk goes by its cached count: one short of what the list now is.)
            controller.Set("deactivatedInstancesListSize", Game.CallBuiltin("ds_list_size", list).AsInt);
            break;
        }
        // (Deactivated by something other than the culling: activated all the same.)
        Game.CallBuiltin("instance_activate_object", wanted);
    }

    // The room's culling controllers.
    private static IEnumerable<Instance> Controllers()
    {
        int count = Game.CallBuiltin("instance_number", (int)GameObjectId.o_cullingController).AsInt;
        for (int c = 0; c < count; c++)
        {
            Instance controller = Game.CallBuiltin("instance_find", (int)GameObjectId.o_cullingController, c);
            if (!controller.IsNone)
                yield return controller;
        }
    }

    // Where the instance sits in any controller's list (-1 with none).
    private static int Listed(Instance instance)
    {
        foreach (Instance controller in Controllers())
        {
            int at = Listed(controller, instance);
            if (at >= 0)
                return at;
        }
        return -1;
    }

    // Where the instance sits in this controller's list (-1 with none). A list entry is the instance as a reference
    // (GameMaker 2022's ids) or as its number (an older save of one).
    private static int Listed(Instance controller, Instance instance)
    {
        GmValue list = controller.Get("deactivatedInstancesList");
        if (list.Kind != GmKind.Real || !Game.CallBuiltin("ds_exists", list, DsList).AsBool)
            return -1;
        int size = Game.CallBuiltin("ds_list_size", list).AsInt;
        for (int i = 0; i < size; i++)
        {
            GmValue entry = Game.CallBuiltin("ds_list_find_value", list, i);
            if (entry.Kind is GmKind.Instance or GmKind.Real && Instance.Of(entry).Persist().Equals(instance))
                return i;
        }
        return -1;
    }
}
