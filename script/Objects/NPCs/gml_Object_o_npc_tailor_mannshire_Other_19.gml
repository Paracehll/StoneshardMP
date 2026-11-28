event_inherited();
scr_selling_loot_category("Head", irandom_range(2, 4), "Chest", irandom_range(2, 4), "Arms", irandom_range(2, 4), "Legs", irandom_range(2, 4), "Waist", irandom_range(2, 3), "Back", irandom_range(1, 3), "sling", irandom_range(4, 6));
scr_selling_loot_object(4774, irandom_range(1, 2), 5035, 1, 5040, 1, 5226, irandom_range(0, 1), 2904, 1, 5045, irandom_range(0, 1), 5083, irandom_range(2, 4), 5082, irandom_range(1, 2), 1491, 1);
scr_selling_loot_singular_stock(1631);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Tent2"))
    scr_selling_loot_singular_stock(7181);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Tent2") && !scr_caravanUpgradeIsOpen("Tent3"))
    scr_selling_loot_singular_stock(2145);

if (scr_chance_value(50) && global.allow_rustybigquiver_selling_mannshire)
    ds_list_add(selling_loot_object, 9685, 1, 9687, 1);
