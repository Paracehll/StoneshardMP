using StoneForge;

namespace StoneshardMP.Features.Trade;

// One-of-a-kind stock items that restock with their trader's other goods.
//
// The game's one-of-a-kind stock - a bought item's name written to the trader's saved singular_stock, and a restock
// leaving a saved name out: once, gone for good - is for goods that stay gone. Some don't: Alda's camping backpack
// and Leif's treasure hunter's backpack, each offered once that follower's loyalty is 75 or more, come back at every
// restock like the rest. The game keeps a stock for goods that come back - selling_loot_object_persistence, an exact
// count added at every restock with no one-of-a-kind gate (Denbrie's captain keeps his 3217 there) - and each of
// these belongs to it: as soon as their shop is set up (the trader's event 9, run each time a trade window opens with
// them, and before a restock reads the lists), the item is taken out of the one-of-a-kind stock and put into the
// persistent one - one at every restock. A bought item is then no longer written to the one-of-a-kind list (the
// buying reads that list), so it comes back; the names already written stay written, and unused.
public sealed class UniqueRestock
{
    // A trader's shop setup - their event 9, run each time a trade window opens with them - and the one-of-a-kind
    // item of theirs that restocks instead: the camping backpack (o_loot_backpack_hunter) in Alda's shop, the
    // treasure hunter's backpack (o_loot_backpack_treasure) in Leif's.
    private static readonly (string Shop, int Item)[] Restocks =
    {
        ("gml_Object_o_npc_alda_caravan_Other_19", 2837),
        ("gml_Object_o_npc_leif_caravan_Other_19", 300),
    };

    public UniqueRestock(ModContext context)
    {
        foreach ((string shop, int item) in Restocks)
            context.OnCode(shop, after: (npc, _) => Stocked(npc, item));
    }

    // A trader's shop set: the item among their one-of-a-kind stock (a loyalty gate or the like put it there), moved
    // to the persistent stock - once (the setup runs each time a window opens with them; the persistent list is not
    // cleared with it, as the one-of-a-kind one is).
    private static void Stocked(Instance npc, int item)
    {
        if (npc.IsNone || !npc.Exists)
            return;
        if (npc.Get("singular_stock_list").AsDsList is not { Exists: true } singular)
            return;
        int at = -1;
        for (int i = 0; i < singular.Count; i++)
            if (singular[i].AsReal == item)
            {
                at = i;
                break;
            }
        if (at == -1)
            return;                              // (the item isn't in their stock: its gate stands unmet)
        singular.RemoveAt(at);
        if (npc.Get("selling_loot_object_persistence").AsDsList is not { Exists: true } persistence)
            return;
        for (int i = 0; i < persistence.Count; i += 2)
            if (persistence[i].AsReal == item)
                return;                          // (already moved: a window had opened with them before)
        persistence.Add(item);
        persistence.Add(1);
    }
}