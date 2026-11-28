event_inherited();

if (0 || global.playerGridX == -4)
{
    var _titleKey = scr_prologue_getTitleKey();
    text = ds_map_find_value_ext(global.location_titles, _titleKey, "N/A");
}
else
{
    text = scr_glmap_getTitle();
}

audioPlayed = false;
sound = scr_globaltile_get("Savezone") ? choose(352, 2333) : 1192;
textOffsetY = global.cameraHeight / 6;
alarmDelay = room_speed * 3;
easeTime = 0;
easeBegin = 0;
easeChange = 1;
easeDuration = room_speed;
addTextDraw = false;
addText = "N/A";
addTextColor = 16777215;
contract_target_check = false;
previousSign = -4;

with (object_index)
{
    if (id != other.id && real(id) > real(other.previousSign))
        other.previousSign = id;
}

alarm[1] = 1;
alarm[2] = alarmDelay;
