event_inherited();
scr_selling_loot_object(5232, irandom_range(0, 1), 2199, irandom_range(0, 1), 5186, irandom_range(1, 2), 5182, irandom_range(1, 2), 5232, irandom_range(0, 1), 5178, irandom_range(0, 2), 2296, irandom_range(0, 2), 4993, irandom_range(0, 2), 5209, irandom_range(0, 2), 1403, 1, 1711, 1);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Workbench"))
    scr_selling_loot_singular_stock(7488);
