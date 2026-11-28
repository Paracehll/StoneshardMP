function scr_free_tile_array(arg0, arg1, arg2, arg3 = true, arg4 = true, arg5 = false, arg6 = false, arg7 = true)
{
    var result = [];
    var k = 0;
    arg0 = scr_round_cell(arg0);
    arg1 = scr_round_cell(arg1);
    var i = -arg2;
    
    while (i <= arg2)
    {
        var j = -arg2;
        
        while (j <= arg2)
        {
            if (i == 0 && j == 0)
            {
            }
            else
            {
                var _x = arg0 + (26 * i);
                var _y = arg1 + (26 * j);
                var _next_validate = true;
                
                if (arg6)
                    _next_validate = scr_grid_next_offset_validate(arg0 div 26, arg1 div 26, i, j);
                
                var _collision_validate = true;
                
                if (arg5)
                {
                    with (o_controller)
                        _collision_validate = astar_get_cell(newgrid, _x div 26, _y div 26) == 0;
                }
                
                if ((!arg7 || !scr_tile_mark_get_instance(_x div 26, _y div 26)) && (!arg4 || !scr_check_collision_not_enemy_around(_x, _y)) && _next_validate && _collision_validate)
                {
                    result[k] = 26 * i;
                    result[k + 1] = 26 * j;
                    k += 2;
                }
            }
            
            j++;
        }
        
        i++;
    }
    
    if (!array_length(result))
        return -4;
    
    if (arg3)
    {
        var n = irandom((array_length(result) / 2) - 1) * 2;
        return [result[n], result[n + 1]];
    }
    else
    {
        return result;
    }
}
