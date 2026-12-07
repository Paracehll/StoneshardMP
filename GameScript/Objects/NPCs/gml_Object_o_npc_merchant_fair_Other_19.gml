event_inherited();
scr_selling_loot_category("armor", irandom_range(4, 5), "weapon", irandom_range(3, 5), "medicine", irandom_range(2, 4), "jewelry", irandom_range(3, 5), "valuable", irandom_range(2, 4), choose("treatise", "book"), 1);
scr_selling_loot_object(5225, 2, 5222, 3, 5224, 3, 1711, irandom_range(1, 2), 3058, 1, 3661, irandom_range(2, 3));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Wheels2"))
    scr_selling_loot_singular_stock(7653);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && !scr_caravanUpgradeIsOpen("Wheels3"))
    scr_selling_loot_singular_stock(2805);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Chest2"))
    scr_selling_loot_singular_stock(1391);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Chest2") && !scr_caravanUpgradeIsOpen("Chest3"))
    scr_selling_loot_singular_stock(137);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Spices"))
    scr_selling_loot_singular_stock(980);
