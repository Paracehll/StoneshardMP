event_inherited();
scr_selling_loot_category("meat", irandom_range(8, 12));
scr_selling_loot_object(choose(3119, 4936), irandom_range(2, 3), 4906, irandom_range(1, 4), 4915, irandom_range(1, 4));

if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Coop"))
    scr_selling_loot_singular_stock(1340, 5267);
