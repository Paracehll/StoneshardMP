event_inherited();
scr_selling_loot_object(6445, irandom_range(7, 12), 5265, irandom_range(2, 6), 5268, irandom_range(2, 4));

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Horses1") && !scr_caravanUpgradeIsOpen("Horses2"))
    scr_selling_loot_singular_stock(8195);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Horses2") && scr_caravanUpgradeIsOpen("Wheels3") && !scr_caravanUpgradeIsOpen("Horses3"))
    scr_selling_loot_singular_stock(6340);
