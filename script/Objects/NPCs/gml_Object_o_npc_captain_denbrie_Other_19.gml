event_inherited();
scr_selling_loot_category("armor", irandom_range(2, 3), "weapon", irandom_range(2, 3));
scr_selling_loot_object(5186, irandom_range(3, 5), 5182, irandom_range(1, 3), 5178, irandom_range(1, 2), 5196, irandom_range(1, 2), 5277, irandom_range(2, 3), 5282, irandom_range(2, 3), 5279, irandom_range(0, 1), 5284, irandom_range(0, 1), 5278, irandom_range(0, 1), 5283, irandom_range(0, 1), 3451, irandom_range(0, 1), 5370, irandom_range(1, 3), 8009, irandom_range(1, 3), 4993, irandom_range(2, 4), 5207, 1, 5236, 1, 5234, 1, choose(5238, 5231, 5228), 1, 1403, 1, 6445, irandom_range(2, 4));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pigeon"))
    scr_selling_loot_singular_stock(8794);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Dummy"))
    scr_selling_loot_singular_stock(6952);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Tent2"))
    scr_selling_loot_singular_stock(7181);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_atr("raceKey") == "Human" && !scr_caravanUpgradeIsOpen("ShrineHuman"))
    scr_selling_loot_singular_stock(8632, 3661, 393);
