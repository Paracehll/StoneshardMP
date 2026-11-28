if (is_activate)
{
    var _x = scr_round_cell(mouse_x);
    var _y = scr_round_cell(mouse_y);
    var _grid_x = _x div 26;
    var _grid_y = _y div 26;
    var _inst = scr_tile_get_instance(_x, _y);
    var _tile_is_free = false;
    
    with (o_player)
    {
        if (!collision_point(_x + 13, _y + 13, o_bear_trap, 0, 0) && scr_tile_distance_xy(x, y, _x, _y) <= 1 && !scr_tile_mark_get_instance(_grid_x, _grid_y))
            _tile_is_free = true;
    }
    
    if (_tile_is_free && (!_inst || !scr_can_be_broken(_inst)))
    {
        distance_check = true;
        draw_sprite(s_bear_trap_set_indicator, scr_pat_prototype(_x, _y, 0, 0), _x, _y);
    }
    else
    {
        distance_check = false;
    }
}
