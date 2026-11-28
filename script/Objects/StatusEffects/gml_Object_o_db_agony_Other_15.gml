event_inherited();

with (target)
{
    var _pain = Pain;
    
    if (is_player())
        _pain = scr_atr("Pain");
    
    var _k1 = math_round(0.33 * _pain);
    var _k2 = math_round(0.5 * _pain);
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Pain_Change", 1);
    ds_map_add(other.data, "Weapon_Damage", -6 - _k1);
    ds_map_add(other.data, "Magic_Power", -9 - _k1);
    ds_map_add(other.data, "Unholy_Resistance", -9 - _k2);
    ds_map_add(other.data, "Fortitude", -9 - _k2);
}
