event_inherited();

if (is_open && instance_exists(owner))
{
    var _count = 0;
    var _enemy_array;
    
    if (is_enemy_skill)
        _enemy_array = scr_enemy_count_around(owner.VSN, false, false, true, owner);
    else
        _enemy_array = scr_enemy_count_player(owner.VSN, true);
    
    var _size = array_length(_enemy_array);
    
    for (var i = 0; i < _size; i++)
    {
        with (_enemy_array[i])
        {
            if (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587))
                _count++;
            
            if (_count == 5)
                break;
        }
    }
    
    if (_count > 0)
    {
        repeat (_count)
        {
            scr_temp_effect_update(2204, owner, "Spells_Energy_Cost", -5, 8, 5);
            scr_temp_effect_update(2204, owner, "Cooldown_Reduction", -5, 8, 5);
        }
    }
}
