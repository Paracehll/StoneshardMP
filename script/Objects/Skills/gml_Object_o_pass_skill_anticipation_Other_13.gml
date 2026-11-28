event_inherited();

if (is_open)
{
    if (instance_exists(target) && instance_exists(owner))
    {
        var _double = 1;
        var _isPlayer = is_player(owner);
        var _isShooting = false;
        
        if (_isPlayer)
        {
            _isShooting = scr_is_weapon_type_shooting();
            
            if (owner.isCrossbowman || owner.isSlingman)
                _double = 2;
        }
        else
        {
            _isShooting = owner.is_shoot;
            
            if (owner.isCrossbowmanEnemy || owner.isSlingman)
                _double = 2;
        }
        
        if (_isShooting)
        {
            if (!object_is_ancestor(target.object_index, o_unit))
            {
                repeat (_double)
                    scr_temp_effect_update(object_index, owner, "Hit_Chance", 2, 6, 5);
                
                exit;
            }
            
            if (attack_result != "miss")
            {
                var _enemy_array = [];
                
                if (_isPlayer)
                {
                    _enemy_array = scr_enemy_count_player(owner.VSN, true);
                }
                else
                {
                    with (owner)
                        _enemy_array = scr_enemy_count_around(VSN, false, false, true);
                }
                
                var _size = array_length(_enemy_array);
                
                for (var i = 0; i < _size; i++)
                {
                    var _target = _enemy_array[i];
                    
                    repeat (_double)
                    {
                        scr_temp_effect_update(object_index, _target, "EVS", -2, 10, 5);
                        scr_temp_effect_update(object_index, _target, "FMB", 2, 10, 5);
                        scr_temp_effect_update(object_index, _target, "Hit_Chance", -2, 10, 5);
                        scr_temp_effect_update(object_index, _target, "CRT", -2, 10, 5);
                    }
                }
            }
        }
    }
}
