event_inherited();

if (instance_exists(owner))
{
    if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("sword")))
    {
        scr_temp_effect_update(object_index, owner, "MP_Restoration", 15, 5, 4);
        var _skill_array = [6223, 6224, 6225];
        var _array_length = array_length(_skill_array);
        _skill_array = array_shuffle(_skill_array);
        var _is_change_kd = false;
        
        for (var i = 0; i < _array_length; i++)
        {
            with (_skill_array[i])
            {
                var _kd = scr_get_value_Dmap(skill, "KD");
                
                if (_kd > 0)
                {
                    scr_map_kd_decrease();
                    
                    with (owner_skill)
                        scr_map_kd_decrease();
                    
                    _is_change_kd = true;
                    break;
                }
            }
            
            if (_is_change_kd)
                break;
        }
    }
}
