function scr_forrest_gen(arg0, arg1, arg2, arg3, arg4)
{
    var xx = scr_round_cell(arg3 + random(arg1));
    var yy = scr_round_cell(arg4 + random(arg2));
    
    if (!scr_or_patern(xx, yy) && !scr_pat_prototype(xx, yy, 0, -2) && !scr_pat_prototype(xx, yy, 0, 2) && !scr_pat_prototype(xx, yy, 2, 0) && !scr_pat_prototype(xx, yy, -2, 0))
        return instance_create_depth(xx, yy, 0, arg0);
}
