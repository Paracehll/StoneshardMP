event_inherited();
scr_selling_loot_category("medicine", irandom_range(4, 5), "alcohol", irandom_range(0, 1), "weapon", irandom_range(1, 3), "armor", irandom_range(1, 3), "jewelry", irandom_range(1, 3), "potion", irandom_range(0, 2), "tool", irandom_range(1, 2), "valuable", irandom_range(1, 3));
scr_selling_loot_object(5225, 1, 5222, irandom_range(2, 3), 5224, irandom_range(0, 2), 1403, 1, 5268, irandom_range(1, 2), 6445, irandom_range(2, 4), 5258, irandom_range(0, 2), 5256, irandom_range(0, 2), 5191, 1, 4774, irandom_range(0, 2), 5084, irandom_range(0, 2), 1711, irandom_range(2, 3), 3661, irandom_range(1, 3));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pigeon"))
    scr_selling_loot_singular_stock(8794);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Coop"))
    scr_selling_loot_singular_stock(1340, 5267);

if (global.allow_backpack_selling_mannshire)
    ds_list_add(selling_loot_object, 5045, irandom_range(0, 1));
