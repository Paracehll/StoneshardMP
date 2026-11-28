event_inherited();
scr_selling_loot_category("weapon", irandom_range(3, 5), "armor", irandom_range(3, 5), "jewelry", irandom_range(3, 5));
scr_selling_loot_singular_stock(1165, 2336, 2884, 5793, 431, 8647);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_atr("raceKey") == "Dwarf" && !scr_caravanUpgradeIsOpen("ShrineDwarf"))
    scr_selling_loot_singular_stock(1657);
