if (is_turn && instance_exists(o_player))
{
    player_move_value = max(0, player_move_value - 1);
    ds_list_insert(player_x, 0, o_player.x);
    ds_list_insert(player_y, 0, o_player.y);
    ds_list_delete(player_x, player_position_max);
    ds_list_delete(player_y, player_position_max);
    var _is_repeat = false;
    var _accum = 0;
    var _k = 4;
    var _sx1 = ds_list_find_value(player_x, 0);
    var _sy1 = ds_list_find_value(player_y, 0);
    var _sx2 = ds_list_find_value(player_x, 1);
    var _sy2 = ds_list_find_value(player_y, 1);
    
    if (_sx1 == _sx2 && _sy1 == _sy2)
        _is_repeat = true;
    
    for (var i = 1; i < 5; i++)
    {
        var _idx = i * 2;
        var _x1 = ds_list_find_value(player_x, _idx);
        var _y1 = ds_list_find_value(player_y, _idx);
        var _x2 = ds_list_find_value(player_x, _idx + 1);
        var _y2 = ds_list_find_value(player_y, _idx + 1);
        
        if (_sx1 == _x1 && _sy1 == _y1 && _sx2 == _x2 && _sy2 == _y2 && !_is_repeat)
            _accum += _k;
        
        _k--;
    }
    
    player_move_value = max(player_move_value, _accum);
    is_turn = false;
}
