event_inherited();
var _stage = instance_number(o_p_fire_burning_offering);
__dsDebuggerMapClear(data);

if (_stage > 0)
{
    ds_map_add(data, "Fire_Damage", 2 * _stage);
    ds_map_add(data, "Damage_Received", -6 * _stage);
    ds_map_add(data, "CRT", 3 * _stage);
}
