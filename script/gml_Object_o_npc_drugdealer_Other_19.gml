event_inherited();
scr_selling_loot_object(5200, irandom_range(1, 3), 5198, irandom_range(0, 2), 5199, irandom_range(0, 2), 5185, irandom_range(1, 3), 5203, irandom_range(1, 3), 5197, irandom_range(0, 2), 3031, irandom_range(2, 3), 5186, irandom_range(3, 5), 5182, irandom_range(3, 4), 5178, irandom_range(1, 2), 5188, 1, 5187, irandom_range(0, 2), 5177, irandom_range(1, 3), 5196, irandom_range(1, 3), 5181, irandom_range(1, 2), 5190, irandom_range(1, 2), 5191, 1, 5192, irandom_range(0, 1));
scr_selling_loot_singular_stock(2129);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Tent2") && !scr_caravanUpgradeIsOpen("Herbs"))
    scr_selling_loot_singular_stock(1246);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Foraging"))
    scr_selling_loot_singular_stock(1697, "Sickle");
