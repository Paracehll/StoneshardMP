event_inherited();

if (!scr_dialogue_complete("blackTabletFinal00"))
{
    ds_list_add(selling_loot_object, 5182, 2, 5186, 2, 5196, 1, 5178, 2, 5190, 1, 5234, 2, 5240, 1, 1711, 1, "Pickaxe", 1, 3058, 1, 3661, 1, 5257, irandom_range(1, 2));
}
else
{
    __dsDebuggerListClear(selling_loot_object);
    scr_selling_loot_category("tool", irandom_range(0, 2), "weapon", irandom_range(1, 3), "armor", irandom_range(1, 3), "jewelry", irandom_range(1, 3), "medicine", irandom_range(0, 4), "scroll", irandom_range(0, 2), "valuable", irandom_range(1, 4));
}
