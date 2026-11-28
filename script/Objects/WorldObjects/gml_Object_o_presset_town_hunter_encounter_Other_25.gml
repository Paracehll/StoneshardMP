event_inherited();
var _timestamp = scr_globaltile_timestamp_get("hunter");
var _days = scr_globaltile_get("hunterDays", global.playerGridX, global.playerGridY, -1);

if (_timestamp == -1 || scr_timeGetPassed(_timestamp, 3) >= _days)
{
    var _isHunterLocated = choose(true, false);
    var _isHunterLocatedPrevious = scr_globaltile_get("isHunterLocated", global.playerGridX, global.playerGridY, -1);
    
    if (_isHunterLocated != _isHunterLocatedPrevious)
    {
        var _presetName = choose("r_prce_Trapper_A", "r_prce_Trapper_B");
        var _presetNamePrevious = scr_globaltile_get("hunterPresetName", global.playerGridX, global.playerGridY, "N/A");
        var _otherPresetNamePrevious = scr_globaltile_get("hunterPresetName", other_town_x, other_town_y, "N/A");
        _days = choose(1, 2);
        var _locationTag = scr_locationGenerateTag();
        var _roomTag = scr_locationRoomGenerateTag();
        scr_globaltile_set("isHunterLocated", _isHunterLocated);
        scr_globaltile_set("isHunterLocated", !_isHunterLocated, other_town_x, other_town_y);
        scr_globaltile_set("hunterPresetName", _presetName);
        scr_globaltile_set("hunterPresetName", _presetName, other_town_x, other_town_y);
        
        if (_presetNamePrevious != "N/A")
            scr_locationRoomPresetDelete(scr_locationGenerateTag(global.playerGridX, global.playerGridY), scr_locationRoomGenerateTagGlobal(), _presetNamePrevious);
        
        if (_otherPresetNamePrevious != "N/A")
            scr_locationRoomPresetDelete(scr_locationGenerateTag(other_town_x, other_town_y), scr_locationRoomGenerateTagGlobal(), _otherPresetNamePrevious);
    }
    
    scr_globaltile_set("hunterDays", _days);
    scr_globaltile_set("hunterDays", _days, other_town_x, other_town_y);
    scr_globaltile_timestamp_set("hunter", scr_timeGetTimestamp());
    scr_globaltile_timestamp_set("hunter", scr_timeGetTimestamp(), other_town_x, other_town_y);
}

if (scr_globaltile_get("isHunterLocated", global.playerGridX, global.playerGridY, false))
    presetName = scr_globaltile_get("hunterPresetName");
