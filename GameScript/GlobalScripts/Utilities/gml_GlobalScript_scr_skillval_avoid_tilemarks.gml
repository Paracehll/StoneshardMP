function scr_skillval_avoid_tilemarks(arg0, arg1, arg2)
{
    with (arg1)
    {
        var _x = x div 26;
        var _y = y div 26;
        
        with (o_controller)
        {
            var _tile_mark = scr_tile_mark_get_instance(_x, _y);
            
            with (_tile_mark)
                return -50;
        }
    }
    
    return 0;
}
