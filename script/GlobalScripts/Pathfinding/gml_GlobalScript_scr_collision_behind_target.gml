function scr_collision_behind_target(arg0 = target, arg1 = id, arg2 = false)
{
    with (arg0)
    {
        var side = scr_side_point_target(arg1.x div 26, arg1.y div 26, x div 26, y div 26);
        var point_x = x - side[0];
        var point_y = y - side[1];
        
        if (scr_pat_prototype(point_x, point_y, 0, 0))
            return true;
        
        if (arg2)
        {
            if (scr_aoe_escape_mark_check(point_x div 26, point_y div 26, false))
                return true;
        }
    }
    
    return false;
}
