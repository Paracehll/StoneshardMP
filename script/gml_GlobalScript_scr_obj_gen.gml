function scr_obj_gen(arg0, arg1, arg2, arg3, arg4)
{
    var xx = scr_round_cell(arg3 + (random(arg1) * choose(-1, 1)));
    var yy = scr_round_cell(arg4 + (random(arg2) * choose(-1, 1)));
    
    if (!scr_or_patern(xx, yy) && !scr_pat_prototype(xx, yy, 0, -1) && !scr_pat_prototype(xx, yy, 0, 1) && !scr_pat_prototype(xx, yy, 1, 0) && !scr_pat_prototype(xx, yy, -1, 0))
        instance_create_depth(xx + 13, yy + 13, 0, arg0);
}
