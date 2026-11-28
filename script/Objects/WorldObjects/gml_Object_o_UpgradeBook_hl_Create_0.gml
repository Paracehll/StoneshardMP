event_inherited();
placelist = [0, 1];
in_grid = false;

scriptEvent = function()
{
    scr_journalOpen(1);
    
    if (scr_quest_get_progress("CaravanUpgrades", "CaravanUpgrades_Book") == 0)
    {
        scr_quest_set_progress("CaravanUpgrades", "CaravanUpgrades_Book", 1);
        scr_quest_set_progress("CaravanUpgrades", "CaravanUpgrades_Upgrade", 0);
    }
};
