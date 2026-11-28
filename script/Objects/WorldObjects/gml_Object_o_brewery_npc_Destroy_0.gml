event_inherited();

if (is_full_destroy)
{
    scr_dialogue_brewery_discard_brewer_route();
    scr_delete_npc();
}

if (scr_quest_get_progress("Brewery", "BreweryHelp") >= 0)
    scr_quest_set_progress("Brewery", "BreweryHelp", -1);
