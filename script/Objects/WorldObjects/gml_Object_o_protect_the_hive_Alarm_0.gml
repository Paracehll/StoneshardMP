if (instance_exists(owner) && instance_exists(target))
{
    if (turn_count)
    {
        alarm[0] = 15;
        turn_count--;
        var _hit = 0;
        
        with (owner)
        {
            _hit = scr_skill_attack();
            
            if (_hit)
            {
                var _ally_array = scr_enemy_find_ally_target(true, false, VSN);
                var _ally_count = array_length(_ally_array);
                scr_skill_category_change_KD_enemy(id, -_ally_count);
                scr_temp_incr_atr("CRT", 3 * _ally_count, 5, id, id);
            }
        }
    }
    else
    {
        event_inherited();
    }
}
else
{
    event_inherited();
}
