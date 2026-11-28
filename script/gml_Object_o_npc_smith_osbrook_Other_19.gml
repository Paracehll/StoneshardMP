event_inherited();
scr_selling_loot_category("Chest", irandom_range(1, 2), "Head", irandom_range(1, 2), "Legs", irandom_range(1, 2), "Arms", irandom_range(1, 2), "Waist", 1, "shield", 1, "sword", irandom_range(1, 3), "axe", irandom_range(1, 3), "mace", irandom_range(1, 3), "dagger", irandom_range(1, 3), "2hsword", irandom_range(1, 3), "spear", irandom_range(1, 3), "2hmace", irandom_range(1, 3), "2haxe", irandom_range(1, 3), "sling", irandom_range(1, 2), "2hStaff", 1);
scr_selling_loot_object(5236, irandom_range(1, 2), 5238, irandom_range(0, 1), 5231, irandom_range(0, 2), 1917, irandom_range(0, 2), 5251, irandom_range(2, 4), 2199, irandom_range(0, 1), 5232, irandom_range(0, 1), 5234, 1, 5265, irandom_range(4, 6), "Forging Hammer", 1, "Pickaxe", 1, 5370, irandom_range(2, 3), 8009, irandom_range(2, 3));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    scr_selling_loot_singular_stock(5350);
