event_inherited();
scr_selling_loot_category("medicine", irandom_range(2, 4), "alcohol", irandom_range(2, 4), "weapon", irandom_range(2, 4), "armor", irandom_range(2, 4), "jewelry", irandom_range(2, 4), "potion", irandom_range(1, 3), "tool", irandom_range(0, 2), "material", irandom_range(0, 2), "valuable", irandom_range(2, 3));
scr_selling_loot_object(5225, 1, 5222, irandom_range(0, 1), 5224, irandom_range(0, 2), 1403, irandom_range(0, 1), 5268, irandom_range(0, 1), 4774, irandom_range(0, 2), 1711, irandom_range(1, 2), 3058, 1);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Flagpole"))
    scr_selling_loot_singular_stock(9655);

scr_selling_loot_singular_stock(372);

if (global.allow_backpack_selling_brynn)
    ds_list_add(selling_loot_object, 5045, irandom_range(1, 2));
