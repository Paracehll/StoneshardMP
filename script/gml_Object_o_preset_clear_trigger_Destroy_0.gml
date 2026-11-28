var _id = id;
var _presetTag = roomEntityPresetTag;
var _count = 0;

with (o_preset_clear_trigger)
{
    if (id != _id && roomEntityPresetTag == _presetTag)
        _count++;
}

if (_count == 0)
{
    if (!scr_globaltile_get("isClear", global.playerGridX, global.playerGridY, false))
    {
        scr_globaltile_set("isClear", true);
        event_user(0);
    }
    
    event_user(1);
}
