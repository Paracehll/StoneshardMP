event_inherited();
scr_selling_loot_category("armor", irandom_range(2, 3), "weapon", irandom_range(2, 3), "jewelry", irandom_range(1, 2));
scr_selling_loot_object(5104, irandom_range(0, 2), 5102, irandom_range(0, 2), 5100, irandom_range(0, 4), 5119, irandom_range(2, 5), 5052, irandom_range(3, 5), 5068, irandom_range(2, 4), 96, irandom_range(3, 6), 96, irandom_range(3, 6), 272, irandom_range(1, 3), 3288, irandom_range(2, 3), 1305, irandom_range(1, 2), 5058, irandom_range(2, 4), 2038, irandom_range(5, 8), 2495, irandom_range(0, 1));

if (scr_quest_get_complete("questGuinnelAnswers") && scr_atr("raceKey") == "Dwarf" && !scr_caravanUpgradeIsOpen("ShrineDwarf"))
    scr_selling_loot_singular_stock(1657);

scr_selling_loot_singular_stock(555);
