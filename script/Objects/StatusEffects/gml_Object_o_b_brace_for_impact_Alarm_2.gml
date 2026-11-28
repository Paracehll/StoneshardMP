event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "EVS", 12);
    ds_map_add(other.data, "PRR", 12);
    ds_map_add(other.data, "Stun_Resistance", 12);
    ds_map_add(other.data, "Knockback_Resistance", 12);
    
    if (!other.is_load)
        scr_guiAnimation_ext(x, y, 16217);
    
    var _body_armor;
    
    if (is_player())
        _body_armor = scr_body_get_weight();
    else
        _body_armor = Armor_Type;
    
    if (_body_armor == "Light")
        ds_map_add(other.data, "Crit_Avoid", 50);
}
