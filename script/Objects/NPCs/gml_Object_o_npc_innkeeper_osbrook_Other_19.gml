event_inherited();
scr_selling_loot_category("dish", irandom_range(4, 6), "alcohol", irandom_range(0, 1), "pastry", irandom_range(2, 4), "dairy", irandom_range(1, 2), "fruit", irandom_range(2, 3));
scr_selling_loot_object(5207, 1, 7120, irandom_range(0, 1), 5210, irandom_range(3, 6), 2038, irandom_range(0, 2), 4993, 1, 5258, irandom_range(0, 2), 1238, irandom_range(0, 2), 5256, irandom_range(0, 2));

if (scr_globaltile_reputation_perk_exists("specialtyGoods", village_xy[0], village_xy[1]))
    scr_selling_loot_singular_stock(3551);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    ds_list_add(selling_loot_object, 5254, 1);
