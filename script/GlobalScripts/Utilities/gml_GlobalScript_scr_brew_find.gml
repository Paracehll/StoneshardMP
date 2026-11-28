function scr_brew_find()
{
    if (scr_quest_get_started("Brewery"))
    {
        scr_quest_set_progress("Brewery", "BreweryFind", 1);
        scr_quest_set_progress("Brewery", "BreweryClear", 0);
    }
}
