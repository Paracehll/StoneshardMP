event_inherited();

if (!scr_dialogue_complete("priestMannshireHerbalistOutcome"))
{
    scr_selling_loot_object(5182, irandom_range(1, 3), 5186, irandom_range(1, 2), 5178, 1, 5184, irandom_range(1, 2), 5190, 1, 5179, irandom_range(0, 1), choose(5181, 5188), 1, 3661, irandom_range(1, 3));
    
    if (scr_quest_get_complete("questGuinnelAnswers") && scr_atr("raceKey") == "Human" && !scr_caravanUpgradeIsOpen("ShrineHuman"))
        scr_selling_loot_singular_stock(8632, 3661, 393);
}
else
{
    scr_selling_loot_object(5182, irandom_range(2, 3), 5186, irandom_range(2, 4), 5178, irandom_range(2, 3), 5184, irandom_range(2, 3), 5196, irandom_range(1, 2), 5190, irandom_range(2, 3), 5179, irandom_range(0, 1), 5188, irandom_range(0, 1), 5156, irandom_range(0, 2), 5163, irandom_range(0, 2), 5161, irandom_range(0, 2), 5166, irandom_range(0, 2), 5165, irandom_range(0, 2), 3661, irandom_range(1, 3));
    scr_selling_loot_singular_stock(393);
    
    if (scr_quest_get_complete("questGuinnelAnswers") && scr_caravanUpgradeIsOpen("Pot") && !scr_caravanUpgradeIsOpen("Foraging"))
        scr_selling_loot_singular_stock(1697, "Sickle");
    
    if (scr_quest_get_complete("questGuinnelAnswers") && scr_atr("raceKey") == "Human" && !scr_caravanUpgradeIsOpen("ShrineHuman"))
        scr_selling_loot_singular_stock(8632, 2124);
}
