alarm[0] = 8;

if (scr_quest_get_progress("BlackTablet", "BlackTablet_Kill"))
{
    var _ts = scr_globaltile_timestamp_get("quest_corpse_cleanup");
    
    if (_ts >= 0 && scr_timeGetPassed(_ts, 2) >= 1)
    {
        scr_locationRoomFlagSet(scr_locationGenerateTag(), scr_locationRoomGenerateTag(), 4, true);
        scr_globaltile_timestamp_delete("quest_corpse_cleanup");
    }
}
