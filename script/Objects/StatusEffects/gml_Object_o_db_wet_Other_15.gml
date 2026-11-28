event_inherited();
duration = min(duration, 360);
var _oldStage = stage;

if (duration > 270)
    stage = 4;
else if (duration > 180)
    stage = 3;
else if (duration > 90)
    stage = 2;
else
    stage = 1;

if (_oldStage == 3)
{
    if (stage == 4)
    {
        if (is_player(target))
            scr_random_speech("debuffWet");
    }
}

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Shock_Resistance", -10 * other.stage);
    ds_map_add(other.data, "Frost_Resistance", -7.5 * other.stage);
    ds_map_add(other.data, "Fire_Resistance", 7.5 * other.stage);
    
    if (other.stage >= 2)
    {
        ds_map_add(other.data, "FMB", -2.5 + (2.5 * other.stage));
        ds_map_add(other.data, "Miscast_Chance", -2.5 + (2.5 * other.stage));
    }
}
