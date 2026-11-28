function scr_npc_teleport_to_move()
{
    var _x = x;
    var _y = y;
    var _target = -4;
    
    if (argument_count > 0)
        _target = argument[0];
    else if (array_length(target_array))
        _target = target_array[3];
    
    if (_target != -4)
    {
        if (!(_target.start_x == _target.x && _target.start_y == _target.y))
        {
            if (x == (_target.start_x + 13) && y == (_target.start_y + 13))
            {
                var _xx = _target.x + 13;
                var _yy = _target.y + 13;
                
                if (scr_pat_prototype(_xx, _yy))
                {
                    var _tile = scr_free_tile_array(_xx, _yy, 1);
                    
                    if (array_length(_tile))
                    {
                        _xx += _tile[0];
                        _yy += _tile[1];
                    }
                }
                
                scr_change_coordinat(_xx, _yy);
                scr_collision_add(o_controller.newgrid, _x div 26, _y div 26);
            }
        }
    }
}
