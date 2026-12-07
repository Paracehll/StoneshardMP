event_inherited();
scr_selling_loot_category("armor", irandom_range(1, 3), "weapon", irandom_range(1, 3));
scr_selling_loot_object(5238, irandom_range(0, 1), 5231, irandom_range(1, 2), 5234, 1, 5232, irandom_range(0, 1), 2199, irandom_range(0, 1), 1887, irandom_range(1, 4), 4657, irandom_range(1, 3), 5265, 4, 5251, irandom_range(2, 4), "Pickaxe", 1, 5370, 2, 8009, 2, 1711, 1);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    scr_selling_loot_singular_stock(5350);
