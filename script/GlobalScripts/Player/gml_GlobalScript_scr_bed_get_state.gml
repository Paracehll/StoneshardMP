function scr_bed_get_state(arg0)
{
    with (arg0)
    {
        if (object_is_ancestor(object_index, c_bed_sleep_tavern) && scr_globaltile_get("Type") == "Settlement")
        {
            var _tileLocation = scr_globaltile_get("Location");
            var _freeBed = _tileLocation == "OsbrookBrewery";
            
            if (!_freeBed && scr_timeGetPassed(scr_globaltile_get("rentRoomTimestamp"), 3) >= scr_globaltile_get("rentRoomDays"))
                return 0;
        }
        
        var _owner = scr_glmap_getOwnerLocation();
        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        
        if (_faction != -4 && scr_globalFraction(_faction, "Crime Status") >= 1)
            return 1;
        
        if (scr_getAgredMobsCount())
            return 2;
        
        if (scr_player_have_dead_buffs())
            return 3;
    }
    
    return 4;
}
