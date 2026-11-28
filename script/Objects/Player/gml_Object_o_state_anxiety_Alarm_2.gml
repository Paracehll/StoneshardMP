event_inherited();
scr_random_speech("anxiety");
var _data = data;

with (o_player)
{
    __dsDebuggerMapClear(_data);
    ds_map_add(_data, "EVS", 5);
    ds_map_add(_data, "Damage_Received", -5);
    ds_map_add(_data, "FMB", 0);
    ds_map_add(_data, "Hit_Chance", 0);
    ds_map_add(_data, "Miscast_Chance", 0);
}
