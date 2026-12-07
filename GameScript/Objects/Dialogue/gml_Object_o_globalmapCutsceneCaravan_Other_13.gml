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
        easingFillingSound = 431;
        easingScaleSound = 305;
        easingState = 0;
        easingScaleSpriteIndexEnd = 16889;
        easingFillingPercentSpeed = 100 / (scr_caravanSettingsGetCampingTime(other.endGridX, other.endGridY) * 20);
        easingFinished = false;
        
        if (scr_caravanUpgradeIsOpen("Info"))
            scr_globalmapPaperUpdateRadius(other.endGridX, other.endGridY, 4, false);
        
        break;
    }
    
    if (easingState == 0)
    {
        var _campingTime = scr_caravanSettingsGetCampingTime(other.endGridX, other.endGridY);
        var _campingTimeFrames = _campingTime * 20;
        var _campingTimeSeconds = _campingTime * 3600;
        other.timeSecondsPassed += (_campingTimeSeconds / _campingTimeFrames);
        break;
    }
}

if (easingPercent == 100)
{
    with (o_player)
    {
        scr_atr_set("localX", x);
        scr_atr_set("localY", y);
        global.position_tag = "caravan";
    }
    
    with (o_fogrender)
        event_user(1);
    
    scr_caravanPositionSet(endGridX, endGridY);
    scr_caravanCooldownUpdate(tilesCount);
    scr_caravanFollowerPerksSetValue("Forced_March", "is_activated", false);
    var _eventTriggerArray = scr_caravanEventDataGet("trigger_array");
    
    if (!__is_undefined(_eventTriggerArray) && _eventTriggerArray[0] == "location")
        scr_caravanEventDelete();
    
    var _hoursPassed = scr_timeGetPassed(timestamp, 2);
    
    if (!steam_get_achievement("Around_Aldor"))
    {
        var _tilesPerDay = scr_atr("Around_Aldor") + tilesCount;
        scr_atr_set_simple("Around_Aldor", _tilesPerDay);
        
        if (_tilesPerDay >= 70)
        {
            steam_set_achievement("Around_Aldor");
            scr_atr_set_simple("Around_Aldor", 0);
        }
    }
    
    scr_characterStatsUpdateAdd("timeRoad", _hoursPassed * 120);
    scr_characterStatsUpdateAdd("traversedTiles", tilesCount);
    var _sleepType = -4;
    var _roomNext = -4;
    
    if (isMoving)
    {
        global.playerGridX = endGridX;
        global.playerGridY = endGridY;
        _sleepType = 13;
        _roomNext = scr_globaltile_get_room(endGridX, endGridY);
    }
    else
    {
        _sleepType = 14;
        _roomNext = scr_globaltile_get_room(global.playerGridX, global.playerGridY);
    }
    
    scr_smoothSaveSleep(-4, _sleepType, _hoursPassed, false, false, false, _roomNext, room_speed, room_speed);
    scr_globalmapCutsceneCartStateUpdate(-1);
}
