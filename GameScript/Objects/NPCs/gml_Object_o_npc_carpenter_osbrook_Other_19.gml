event_inherited();
scr_selling_loot_category("bow", irandom_range(2, 3), "crossbow", irandom_range(2, 3), "mace", irandom_range(2, 3), "2hStaff", irandom_range(3, 4), "2hmace", irandom_range(1, 2), "shield", irandom_range(3, 4));
scr_selling_loot_object(5277, irandom_range(2, 4), 5282, irandom_range(2, 4), 5278, irandom_range(0, 1), 5283, irandom_range(0, 1), 5279, irandom_range(0, 1), 5284, irandom_range(0, 1), "Carpenter Hammer", 1);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Wheels2"))
    scr_selling_loot_singular_stock(7653);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Workbench"))
    scr_selling_loot_singular_stock(7488);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Dummy"))
    scr_selling_loot_singular_stock(6952);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Chest2"))
    scr_selling_loot_singular_stock(1391);
