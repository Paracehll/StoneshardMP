using System;
using StoneForge;

[assembly: HookScript(nameof(Scripts.scr_locationRoomEntityDynamicLoad))]

namespace StoneshardMP.Features.Loot;

// The game skips the "drop" list when a location's loot respawns (flag 16). Only equipment dropped
// by DeathSync gets an exemption. Its data map travels in both the room save and LootSync's item JSON.
internal sealed class DeathDrops
{
    private const string DropTag = "drop";
    private const string KeepTag = "mpKeep";
    private readonly string _gearKey;
    private Instance _dropping;

    public DeathDrops(ModContext context, Func<bool> inSharedWorld)
    {
        _gearKey = context.Id + ":DeathGear";
        Scripts.scr_locationRoomEntityDynamicLoad.Before(context, call =>
        {
            if (call.Args.Length >= 4 && call.Args[0].AsString == "lootMap" && inSharedWorld()
                && call.Args[1].AsDsMap is { } tags)
                PrepareLoot(tags, ExcludesDrops(call.Args[3]));
            return false;
        });
    }

    // User event 15 clones the inventory data into the ground item. Mark it before that clone:
    // DeathSync flushes and saves immediately, before GroundItems.OnAdded runs on the next frame.
    public void Drop(Instance item)
    {
        bool worn = item.Get("equipped").AsBool;
        bool gear = worn || item.Get("can_equip").AsBool;
        if (item.Get("data").AsDsMap is { } data)
        {
            if (gear)
                data[_gearKey] = 1;
            // The game refuses to drop a worn cursed item. Count it as gear before taking it off.
            if (worn && data["is_cursed"].AsBool)
                item.Set("equipped", false);
        }
        item.Set("forced_drop", true);
        _dropping = gear ? item.Persist() : default;
        try
        {
            Game.CallBuiltinAs("event_user", item, item, 15);
        }
        finally
        {
            _dropping = default;
        }
    }

    // A pickup copies the data back into inventory. Any later drop, including a throw or a wound,
    // must shed the old exemption before the next clone. All of those can also have forced_drop set.
    public void BeforeDrop(Instance item)
    {
        if (!item.Equals(_dropping) && item.Get("data").AsDsMap is { } data && data.Has(_gearKey))
            data.Remove(_gearKey);
    }

    public bool Protected(Instance item) => item.Get("data").AsDsMap is { } data && data.Has(_gearKey);

    private static bool ExcludesDrops(GmValue excluded)
    {
        if (excluded.AsArray is { } tags)
            for (int i = 0; i < tags.Length; i++)
                if (tags[i].Kind == GmKind.String && tags[i].AsString == DropTag)
                    return true;
        return false;
    }

    private void PrepareLoot(DsMap tags, bool respawning)
    {
        // Old saves used mpKeep for every player drop. Return those to the game's list even
        // on a respawn. On a normal visit all items get the game's usual ground behaviour.
        SortDrops(tags, KeepTag, respawning);
        if (respawning)
            SortDrops(tags, DropTag, respawning);
    }

    private void SortDrops(DsMap tags, string fromTag, bool respawning)
    {
        if (tags.GetList(fromTag) is not { } from)
            return;
        DsList? to = null;
        for (int i = from.Count - 1; i >= 0; i--)
        {
            if (from.GetMap(i) is not { } entry)
                continue;
            bool protect = respawning && entry.GetMap("dataMap") is { } data && data.Has(_gearKey);
            string toTag = protect ? KeepTag : DropTag;
            if (toTag == fromTag)
                continue;
            DsList target = to ??= GetOrCreateList(tags, toTag);
            // RemoveAt would destroy the nested map. Detach it and transfer ownership instead.
            Game.CallBuiltin("ds_list_delete", from.Id, i);
            target.AddMap(entry);
        }
        if (from.Count == 0)
            tags.Remove(fromTag);
    }

    private static DsList GetOrCreateList(DsMap tags, string tag)
    {
        if (tags.GetList(tag) is { } existing)
            return existing;
        var list = DsList.Create();
        tags.AddList(tag, list);
        return list;
    }
}
