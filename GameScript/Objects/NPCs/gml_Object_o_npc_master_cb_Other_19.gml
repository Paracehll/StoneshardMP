event_inherited();
scr_selling_loot_object(3453, irandom_range(1, 2), 5269, irandom_range(4, 8), 6427, irandom_range(1, 3), 4993, irandom_range(1, 2), 5186, irandom_range(0, 2), 5182, irandom_range(0, 2), 5178, irandom_range(0, 2), 1403, irandom_range(0, 1), 5240, 1, 1711, irandom_range(2, 3), choose(5209, 5218), irandom_range(0, 2), 5226, irandom_range(0, 1), 5232, irandom_range(0, 1));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Workbench"))
    scr_selling_loot_singular_stock(7488);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Tent2"))
    scr_selling_loot_singular_stock(7181);
