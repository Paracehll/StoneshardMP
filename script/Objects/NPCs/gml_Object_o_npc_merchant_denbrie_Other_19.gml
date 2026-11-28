event_inherited();
scr_selling_loot_category("tool", irandom_range(0, 2), "alcohol", irandom_range(0, 2), "weapon", irandom_range(0, 4), "armor", irandom_range(0, 4), "jewelry", irandom_range(0, 5), "medicine", irandom_range(0, 4), "scroll", irandom_range(0, 2), "junk", irandom_range(4, 8), "material", irandom_range(2, 6), "valuable", irandom_range(0, 2), "vegetable", irandom_range(2, 5));
scr_selling_loot_object(2038, irandom_range(0, 2), 5268, irandom_range(1, 3), 5084, irandom_range(1, 2), 5258, irandom_range(0, 2), 5256, irandom_range(0, 2), 5257, irandom_range(1, 2), 5251, irandom_range(2, 4), 5265, irandom_range(0, 2), 5083, irandom_range(1, 2), 5082, irandom_range(0, 1), 5253, irandom_range(1, 4), 4774, irandom_range(0, 2), "Pickaxe", 1, 1711, irandom_range(2, 3), 3058, 1);
scr_selling_loot_singular_stock(393, 2124);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Coop"))
    scr_selling_loot_singular_stock(1340, 5267);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Pot"))
    scr_selling_loot_singular_stock(5350, 5254);

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Wheels2") && scr_caravanUpgradeIsOpen("Horses1") && !scr_caravanUpgradeIsOpen("Horses2"))
    scr_selling_loot_singular_stock(8195, 5265);

if (scr_quest_get_complete("questGuinnelAnswers") && !scr_caravanUpgradeIsOpen("Wheels2"))
    scr_selling_loot_singular_stock(7653);

if (global.allow_backpack_selling_denbrie)
    ds_list_add(selling_loot_object, 5045, irandom_range(0, 1));
