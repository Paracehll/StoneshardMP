event_inherited();

if (is_open)
{
    var _enemy_count = 0;
    
    with (o_enemy)
    {
        if (visible && (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587)))
        {
            _enemy_count++;
            
            if (_enemy_count == 3)
                break;
        }
    }
    
    repeat (_enemy_count)
        scr_temp_effect_update(object_index, target, "Shock_Resistance", -10, 6, 3);
}
