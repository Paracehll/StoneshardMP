function scr_nature_snake_spawn(arg0)
{
    if (fillSurfaceMobs)
    {
        while (true)
        {
            var _shift = 130;
            var _x = scr_round_cell(irandom_range(_shift, room_width - _shift));
            var _y = scr_round_cell(irandom_range(_shift, room_height - _shift));
            var _flag = true;
            
            with (c_questplace)
            {
                if (point_distance(x, y, _x, _y) < 100)
                {
                    _flag = false;
                    break;
                }
            }
            
            if (_flag && !position_meeting(_x, _y, o_hut_wall) && !scr_pat_prototype(_x, _y, 0, 0))
            {
                instance_create_depth(_x, _y, 0, o_snake_trap);
                arg0--;
            }
            else
            {
                scr_chance_value(1);
            }
            
            arg0--;
            
            if (arg0 <= 0)
                break;
        }
    }
}
