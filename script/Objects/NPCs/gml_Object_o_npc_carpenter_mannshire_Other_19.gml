event_inherited();
scr_selling_loot_category("2hStaff", irandom_range(3, 5), "bow", irandom_range(3, 5), "crossbow", irandom_range(3, 5), "shield", irandom_range(4, 6));
scr_selling_loot_object(5277, irandom_range(2, 4), 5282, irandom_range(2, 4), 5278, 1, 5283, 1, 5279, 1, 5284, 1, 2836, 1, "Carpenter Hammer", 1);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Workbench"))
    scr_selling_loot_singular_stock(7488);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Dummy"))
    scr_selling_loot_singular_stock(6952);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Chest2"))
    scr_selling_loot_singular_stock(1391);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Chest2") && !scr_caravanUpgradeIsOpen("Chest3"))
    scr_selling_loot_singular_stock(137);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels3") && scr_caravanUpgradeIsOpen("Chest3") && !scr_caravanUpgradeIsOpen("Chest4"))
    scr_selling_loot_singular_stock(660);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Wheels2"))
    scr_selling_loot_singular_stock(7653);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && !scr_caravanUpgradeIsOpen("Wheels3"))
    scr_selling_loot_singular_stock(2805);
