function scr_forrest_gen_ext(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = true)
{
    var width = arg1;
    var height = arg2;
    var xx = arg3;
    var yy = arg4;
    var predicat = true;
    
    if (arg6)
        predicat = !scr_or_patern(xx, yy) && !scr_pat_prototype(xx, yy, 0, -arg5) && !scr_pat_prototype(xx, yy, 0, arg5) && !scr_pat_prototype(xx, yy, arg5, 0) && !scr_pat_prototype(xx, yy, -arg5, 0);
    
    if (predicat)
    {
        with (c_questplace)
        {
            if (point_distance(x, y, xx, yy) < destroy_radius)
                return 1;
        }
        
        return instance_create_depth((xx div 26) * 26, (yy div 26) * 26, 0, arg0);
    }
    
    return -4;
}
