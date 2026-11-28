function scr_player_move(arg0, arg1)
{
    var _is_rest;
    
    with (o_Meditative_Attitude)
        _is_rest = is_activate;
    
    scr_rest_disable(5376);
    
    with (o_db_crowbar)
        event_user(6);
    
    if (!_is_rest)
    {
        with (o_player)
        {
            var _irrationality = false;
            
            if (instance_exists(o_state_irrationality))
            {
                var _chance = 5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10));
                _chance = clamp(_chance, 0, 100);
                
                if (scr_chance_value(_chance))
                {
                    _irrationality = true;
                    scr_random_speech("irrationality");
                }
            }
            
            if ((!ds_list_empty(inversion) && scr_chance_value(50)) || _irrationality)
            {
                arg0 = choose(x - 26, x, x + 26);
                arg1 = choose(y - 26, y, y + 26);
                
                if (arg0 == x && arg1 == y)
                    arg0 = choose(x + 26, x - 26);
                
                with (o_db_confuse)
                    shine = 200;
                
                with (o_db_pain2)
                    shine = 200;
                
                with (o_db_pain3)
                    shine = 200;
            }
            else
            {
                var _enemy = -4;
                var _enemyArray = scr_enemy_count_player(VSN, true, true, true);
                
                if (array_length(_enemyArray) > 0)
                    _enemy = _enemyArray[0];
                
                if (instance_exists(_enemy))
                {
                    with (o_state_frenzy)
                    {
                        if (scr_chance_value(save_counter))
                        {
                            var _array = scr_tile_around_target(_enemy, 1, 1);
                            
                            if (array_length(_array))
                            {
                                arg0 = _enemy.x + _array[0];
                                arg1 = _enemy.y + _array[1];
                                shine = 200;
                                scr_random_speech("frenzy_move");
                            }
                        }
                    }
                }
            }
            
            if (is_allow_actions() && scr_turnallow(arg0, arg1) && ds_list_empty(lock_turn))
            {
                scr_noise_produce(scr_noise_moving(), grid_x, grid_y);
                step = 0;
                path = -1;
                way_diss = 1;
                scr_turn(arg0, arg1);
                end_turn = false;
            }
            else if (!ds_list_empty(lock_turn))
            {
                if (instance_exists(o_floor_target))
                {
                    if (o_floor_target.can_move)
                        scr_skip_turn();
                }
            }
        }
    }
}
