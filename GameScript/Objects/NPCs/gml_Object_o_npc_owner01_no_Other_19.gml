event_inherited();
scr_selling_loot_object(2234, irandom_range(1, 2), 4962, irandom_range(8, 12), 5207, 1, 5186, irandom_range(0, 2), 5182, irandom_range(0, 1), 5232, irandom_range(0, 1), 988, irandom_range(1, 2), 5008, irandom_range(1, 2));

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Foraging"))
    scr_selling_loot_singular_stock(1697);
