event_inherited();
scr_selling_loot_category("medicine", irandom_range(0, 2), "alcohol", irandom_range(1, 2), "weapon", irandom_range(1, 2), "armor", irandom_range(1, 2), "jewelry", irandom_range(0, 2), "tool", irandom_range(2, 5), "material", irandom_range(2, 4), "valuable", irandom_range(0, 2));
scr_selling_loot_object(5225, 1, 5222, irandom_range(0, 1), 5224, irandom_range(0, 2), 1403, irandom_range(0, 1), 5268, irandom_range(0, 1), 5258, irandom_range(0, 2), 5256, irandom_range(0, 2), 5084, irandom_range(0, 2), 4774, irandom_range(0, 2), 5226, 1, 1711, 1, 3058, 1, 3661, irandom_range(1, 2));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    scr_selling_loot_singular_stock(5350, 5254);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Horses1") && !scr_caravanUpgradeIsOpen("Horses2"))
    scr_selling_loot_singular_stock(8195, 5265);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Wheels2"))
    scr_selling_loot_singular_stock(7653);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Chest2"))
    scr_selling_loot_singular_stock(1391);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Tent2"))
    scr_selling_loot_singular_stock(7181);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Coop"))
    scr_selling_loot_singular_stock(1340, 5267);
