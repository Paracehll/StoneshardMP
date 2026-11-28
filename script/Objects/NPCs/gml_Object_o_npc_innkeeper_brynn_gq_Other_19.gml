event_inherited();
scr_selling_loot_category("dish", irandom_range(5, 7), "alcohol", irandom_range(2, 4), "pastry", irandom_range(3, 5), "dairy", irandom_range(1, 2), "fruit", irandom_range(2, 3));
scr_selling_loot_object(5207, 1, 5210, irandom_range(8, 12), 4993, 1, 5258, irandom_range(0, 2), 1238, irandom_range(0, 2), 5256, irandom_range(0, 2));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    ds_list_add(selling_loot_object, 5254, 1);
