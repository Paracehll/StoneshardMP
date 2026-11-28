event_inherited();
scr_selling_loot_object(2949, irandom_range(1, 3), 2296, irandom_range(0, 2), 4993, irandom_range(0, 2), 1326, irandom_range(0, 2), 5186, irandom_range(1, 2), 5182, irandom_range(1, 2), 5178, irandom_range(0, 1), 1711, 1, 1403, irandom_range(0, 1), 5238, irandom_range(0, 1), 5190, irandom_range(0, 1), 5240, irandom_range(0, 1), choose(5209, 5213, 5217, 5218), irandom_range(0, 1));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Workbench"))
    scr_selling_loot_singular_stock(7488);
