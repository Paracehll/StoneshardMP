event_inherited();
scr_selling_loot_object(5253, irandom_range(6, 10), 6445, irandom_range(2, 5), 5265, irandom_range(0, 4), 5268, irandom_range(0, 2));

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Horses1") && !scr_caravanUpgradeIsOpen("Horses2"))
    scr_selling_loot_singular_stock(8195);
