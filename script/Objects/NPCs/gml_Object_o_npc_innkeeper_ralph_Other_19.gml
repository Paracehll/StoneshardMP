event_inherited();
scr_selling_loot_category("dish", irandom_range(2, 4), "alcohol", irandom_range(0, 1), "pastry", irandom_range(1, 3), "dairy", irandom_range(0, 1), "fruit", irandom_range(1, 2));
scr_selling_loot_object(5207, 1, 599, irandom_range(1, 2), 4993, 1, 5210, irandom_range(2, 4), 5258, irandom_range(0, 1), 1238, irandom_range(0, 1), 5256, irandom_range(0, 1));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    ds_list_add(selling_loot_object, 5254, 1);

scr_selling_loot_singular_stock(2936);
