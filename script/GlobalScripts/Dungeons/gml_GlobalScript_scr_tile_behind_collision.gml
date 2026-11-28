function scr_tile_behind_collision(arg0, arg1, arg2 = false)
{
    if (!arg2)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    var _result = -4;
    var _newgrid = o_controller.newgrid;
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            if (i == 0 && j == 0)
                continue;
            
            if (astar_get_cell(_newgrid, arg0 + i, arg1 + j) == -1 && astar_get_cell(_newgrid, arg0 - i, arg1 - j) != -1)
            {
                _result = [((arg0 - i) + 0.5) * 26, ((arg1 - j) + 0.5) * 26];
                break;
            }
        }
    }
    
    return _result;
}
