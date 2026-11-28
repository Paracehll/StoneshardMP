event_inherited();
scr_selling_loot_category("weapon", irandom_range(6, 9), "armor", irandom_range(6, 9), "jewelry", irandom_range(2, 4), "potion", irandom_range(0, 2), "dish", irandom_range(3, 6), "alcohol", irandom_range(4, 6), "pastry", irandom_range(2, 3), "dairy", irandom_range(2, 3), "fruit", irandom_range(2, 3));

if (scr_globaltile_reputation_perk_exists("specialtyGoods", village_xy[0], village_xy[1]))
    scr_selling_loot_singular_stock(3342, 8030);

scr_selling_loot_singular_stock(9, 6117);
scr_selling_loot_object(5207, 1);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    scr_selling_loot_singular_stock(5350, 5254);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Horses1") && !scr_caravanUpgradeIsOpen("Horses2"))
    scr_selling_loot_singular_stock(8195);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels3") && !scr_caravanUpgradeIsOpen("Horses3"))
    scr_selling_loot_singular_stock(6340);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Chest2"))
    scr_selling_loot_singular_stock(1391);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Chest2") && !scr_caravanUpgradeIsOpen("Chest3"))
    scr_selling_loot_singular_stock(137);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels3") && scr_caravanUpgradeIsOpen("Chest3") && !scr_caravanUpgradeIsOpen("Chest4"))
    scr_selling_loot_singular_stock(660);

if (global.allow_backpack_selling_willow)
    ds_list_add(selling_loot_object, 5045, irandom_range(0, 1));
