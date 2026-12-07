event_inherited();
scr_selling_loot_object(5196, irandom_range(0, 1), 5209, irandom_range(0, 2), 1403, irandom_range(0, 1), 5084, irandom_range(0, 2), 4928, irandom_range(0, 5), choose(5238, 5231, 5228), irandom_range(0, 1), 1667, irandom_range(5, 8), 5219, irandom_range(2, 4), 4997, irandom_range(2, 3), 4915, irandom_range(0, 3), 5207, 1, 6445, irandom_range(2, 4), 1711, 1);
scr_selling_loot_singular_stock(1931);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Coop"))
    scr_selling_loot_singular_stock(1340);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Horses1") && !scr_caravanUpgradeIsOpen("Horses2"))
    scr_selling_loot_singular_stock(8195);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Wheels2"))
    scr_selling_loot_singular_stock(7653);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Chest2"))
    scr_selling_loot_singular_stock(1391);
