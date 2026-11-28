event_inherited();
scr_selling_loot_category("weapon", irandom_range(3, 5), "armor", irandom_range(3, 5));
scr_selling_loot_object(5208, irandom_range(0, 1), 5200, irandom_range(0, 1), 5198, irandom_range(0, 1), 5215, irandom_range(1, 2), 5075, irandom_range(0, 1), 5073, irandom_range(0, 1), 5070, irandom_range(0, 1), 5180, irandom_range(0, 1), 5076, irandom_range(0, 1), 5071, irandom_range(0, 1), 4974, irandom_range(1, 3), 4969, irandom_range(4, 6), 4970, irandom_range(2, 3));

if (scr_globaltile_reputation_perk_exists("specialtyGoods", village_xy[0], village_xy[1]))
    scr_selling_loot_singular_stock(5038);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Spices"))
    scr_selling_loot_singular_stock(980);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Incense") && (scr_caravanUpgradeIsOpen("ShrineHuman") || scr_caravanUpgradeIsOpen("ShrineDwarf") || scr_caravanUpgradeIsOpen("ShrineElf")))
    scr_selling_loot_singular_stock(1601);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_atr("raceKey") == "Elf" && !scr_caravanUpgradeIsOpen("ShrineElf"))
    scr_selling_loot_singular_stock(8764);
