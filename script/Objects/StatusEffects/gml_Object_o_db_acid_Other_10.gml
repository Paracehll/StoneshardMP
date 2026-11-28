Caustic_Damage = ds_map_find_value(data, "Caustic_Damage_Self");
scr_damage_with_calc(target, true, 75, id, true);
event_inherited();

with (target)
{
    var _isGround = scr_is_ground(xx, yy);
    
    if (_isGround == -1)
        instance_destroy(other.id);
}
