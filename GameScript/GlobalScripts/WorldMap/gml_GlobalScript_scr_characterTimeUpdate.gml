function scr_characterTimeUpdate(arg0 = 1)
{
    if (!(0 || global.playerGridX == -4))
    {
        global.timeLevel += arg0;
        
        if (instance_exists(o_state_optimism))
            scr_characterStatsUpdateAdd("timeOptimism", arg0);
        
        if (global.floor_counter > 0)
        {
            scr_characterStatsUpdateAdd("timeDungeon", arg0);
        }
        else
        {
            if (scr_isSafeLocation())
                scr_characterStatsUpdateAdd("timeTown", arg0);
            else if (scr_globaltile_get("playerInJail"))
                scr_characterStatsUpdateAdd("timePrison", arg0);
            else
                scr_characterStatsUpdateAdd("timeSurface", arg0);
            
            if (instance_exists(o_rain) && ds_map_find_value(global.weatherDataMap, "active"))
                scr_characterStatsUpdateAdd("timeRain", arg0);
        }
    }
}
