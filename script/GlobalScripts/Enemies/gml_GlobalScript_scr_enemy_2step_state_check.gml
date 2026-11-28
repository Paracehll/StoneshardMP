function scr_enemy_2step_state_check()
{
    var _accum_x = 0;
    var _accum_y = 0;
    enemy_2step_move_value = 0;
    
    for (var i = 0; i < (enemy_2step_number * 2); i += 2)
    {
        var _x = enemy_2step_array[i];
        var _y = enemy_2step_array[i + 1];
        var _m = min(1, abs(_x) + abs(_y));
        _accum_x += _x;
        _accum_y += _y;
        enemy_2step_move_value += _m;
    }
    
    enemy_2step_move_value /= enemy_2step_number;
    enemy_2step_value = abs(_accum_x) + abs(_accum_y);
    
    if (!is_enemy_2step)
    {
        if ((state == "attack" || state == "npc combat") && instance_exists(target))
        {
            enemy_2step_x = target.grid_x;
            enemy_2step_y = target.grid_y;
        }
    }
    
    is_enemy_2step = enemy_2step_move_value > enemy_2step_move_factor && enemy_2step_value < enemy_2step_threshold;
}
