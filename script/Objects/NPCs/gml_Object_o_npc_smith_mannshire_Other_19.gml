event_inherited();
scr_selling_loot_category("Chest", irandom_range(2, 3), "Head", irandom_range(2, 3), "Legs", irandom_range(2, 3), "Arms", irandom_range(2, 3), "Waist", irandom_range(1, 2), "shield", irandom_range(1, 3), "sword", irandom_range(2, 3), "axe", irandom_range(2, 3), "mace", irandom_range(2, 3), "dagger", irandom_range(2, 3), "2hsword", irandom_range(2, 3), "spear", irandom_range(2, 3), "2hmace", irandom_range(2, 3), "2haxe", irandom_range(2, 3), "sling", irandom_range(2, 3), "2hStaff", irandom_range(2, 3));
scr_selling_loot_object("Forging Hammer", 1, "Pickaxe", 1, 5370, irandom_range(2, 4), 8009, irandom_range(2, 4));

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    scr_selling_loot_singular_stock(5350);
