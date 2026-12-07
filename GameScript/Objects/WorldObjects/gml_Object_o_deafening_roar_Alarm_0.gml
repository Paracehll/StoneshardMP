if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

scr_camera_shake(random_range(8, 9));
var _crit = (owner.CRTD / 100) * is_crit;
Psionic_Damage = 5 + _crit;
var _target_array = [];

with (o_unit)
{
    if (id != other.owner && scr_tile_distance_min(id, other.owner) <= 6)
        array_push(_target_array, id);
}

for (var i = 0; i < array_length(_target_array); i++)
{
    var _target = _target_array[i];
    
    with (_target)
        Body_Part_target = scr_choose_body_part("head");
    
    scr_skill_damage(_target);
    var _disarm = false;
    
    if (is_player(_target))
    {
        if (scr_chance_value(35 - _target.Fortitude))
        {
            _disarm = true;
            
            with (o_weapon_slot_parent)
            {
                with (children)
                {
                    if (!ds_map_find_value(data, "is_cursed"))
                    {
                        forced_drop = true;
                        event_user(15);
                    }
                }
            }
        }
    }
    
    if (!_disarm)
    {
        with (_target)
        {
            if (scr_chance_value(50 - Stun_Resistance))
                scr_effect_create(5918, 1, id, other.owner);
            else if (scr_chance_value(100 - Stun_Resistance))
                scr_effect_create(5920, 3, id, other.owner);
        }
    }
}

event_inherited();
