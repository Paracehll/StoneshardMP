function scr_npc_lines_verren_brewery_tell()
{
    scr_quest_set_progress("Brewery", "BreweryTellVerren", 1);
    scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_FindVerrenAlt", 0);
    scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Quest", 1);
    scr_quest_set_complete("Brewery");
    scr_steam_achivment("Professionals_Have_Standards");
    var _brewery = scr_glmap_getLocation("OsbrookBrewery");
    scr_globaltile_reset(_brewery.x, _brewery.y, 198, "OsbrookBreweryEnd2", false);
    scr_globaltile_set("VerrenCart", true, _brewery.x, _brewery.y);
    scr_globaltile_set("DescriptionKey", "OsbrookBreweryEnd2", _brewery.x, _brewery.y);
    scr_globalFractionSetCrime("OakenBrewery", 0, 0, 0);
}
