event_inherited();
scr_selling_loot_category("dish", irandom_range(3, 5), "alcohol", irandom_range(1, 2), "pastry", irandom_range(2, 3), "dairy", irandom_range(0, 2), "fish", irandom_range(3, 5));
scr_selling_loot_object(5207, 1, 5210, irandom_range(4, 6), 4993, 1, 2038, irandom_range(2, 4), 5258, irandom_range(0, 2), 1238, irandom_range(0, 2), 5256, irandom_range(0, 2));
scr_selling_loot_singular_stock(3687);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    ds_list_add(selling_loot_object, 5254, 1);
