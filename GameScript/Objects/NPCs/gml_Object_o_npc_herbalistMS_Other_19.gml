event_inherited();
scr_selling_loot_object(5182, irandom_range(2, 3), 5186, irandom_range(4, 8), 5178, irandom_range(2, 4), 5184, irandom_range(2, 5), 5190, irandom_range(3, 5), 5196, irandom_range(1, 3), 5181, irandom_range(2, 3), 5187, irandom_range(2, 3), 5191, irandom_range(2, 3), 5188, irandom_range(2, 3), 5179, 1, 5084, irandom_range(2, 4), 2015, irandom_range(2, 4));
scr_selling_loot_category("herb", irandom_range(5, 8));

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Tent2") && !scr_caravanUpgradeIsOpen("Herbs"))
    scr_selling_loot_singular_stock(1246);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Foraging"))
    scr_selling_loot_singular_stock(1697, "Sickle");
