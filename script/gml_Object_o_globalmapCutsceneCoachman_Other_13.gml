event_inherited();

with (markID)
{
    if (easingFinished)
    {
        other.easingPercent = 100;
        easingFinished = false;
        break;
    }
    
    if (easingState == -1)
    {
        easingState = 0;
        easingScaleSpriteIndexEnd = 8989;
        easingFinished = false;
        break;
    }
}

if (easingPercent == 100)
{
    scr_globaltile_delete("VerrenCart", global.playerGridX, global.playerGridY);
    scr_globaltile_set("VerrenCart", true, endGridX, endGridY);
    global.playerGridX = endGridX;
    global.playerGridY = endGridY;
    global.position_tag = "fasttravel";
    
    if (scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Travel") == 0 && scr_globaltile_get("Location") == "BrynnSuburbs")
    {
        scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Travel", 1);
        scr_quest_set_complete("GatheringCaravan");
    }
    
    scr_smoothSaveSleep(-4, 12, scr_timeGetPassed(timestamp, 2), false, false, false, scr_globaltile_get_room(endGridX, endGridY), room_speed, room_speed);
    scr_globalmapCutsceneCartStateUpdate(-1);
}
