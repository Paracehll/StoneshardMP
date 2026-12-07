event_inherited();
scr_random_speech("frenzy");
var _data = data;

with (o_player)
{
    __dsDebuggerMapClear(_data);
    ds_map_add(_data, "Weapon_Damage", 25);
    ds_map_add(_data, "Magic_Power", 25);
}
