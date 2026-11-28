function scr_player_enemy_target_validate(arg0, arg1 = 9999)
{
    with (o_state_frenzy)
    {
        if (scr_chance_value(stage))
        {
            var _player_id = o_player.id;
            var _distance = arg1;
            var _array = [];
            
            with (o_enemy)
            {
                if (visible && id != arg0 && scr_isMobAgred(id) && scr_tile_distance(id, _player_id) <= _distance && state != "flee")
                    array_push(_array, id);
            }
            
            var _count = array_length(_array);
            
            if (_count > 0)
            {
                arg0 = _array[irandom(_count - 1)];
                scr_random_speech("frenzy_attack");
            }
        }
    }
    
    return arg0;
}
