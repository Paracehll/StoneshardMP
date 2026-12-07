event_inherited();
scr_selling_loot_object(5182, irandom_range(3, 4), 5186, irandom_range(4, 6), 5178, irandom_range(2, 3), 5184, irandom_range(2, 3), 5190, irandom_range(1, 2), 5196, irandom_range(1, 2), 5181, irandom_range(0, 1), 5172, irandom_range(0, 1), 5170, irandom_range(0, 1), 5166, irandom_range(0, 1), 5148, irandom_range(0, 1), 5151, irandom_range(0, 1), 5152, irandom_range(0, 1), 5156, irandom_range(0, 1), 5161, irandom_range(0, 1), 5175, irandom_range(0, 1), 5176, irandom_range(0, 2), 5084, irandom_range(1, 2), 5191, irandom_range(0, 1), 2015, irandom_range(0, 3));
scr_selling_loot_singular_stock(2129, 1631);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Tent2") && !scr_caravanUpgradeIsOpen("Herbs"))
    scr_selling_loot_singular_stock(1246);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Foraging"))
    scr_selling_loot_singular_stock(1697, "Sickle");
