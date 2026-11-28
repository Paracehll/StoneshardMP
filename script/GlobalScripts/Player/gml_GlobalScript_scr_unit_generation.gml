function scr_unit_generation(arg0, arg1, arg2, arg3, arg4)
{
    var xx = scr_round_cell(arg3 + random(arg1));
    var yy = scr_round_cell(arg4 + random(arg2));
    
    if (!scr_pat_prototype(xx, yy, 0, 0))
    {
        if (!collision_circle(xx, yy, 26, o_barrier, 0, 0))
            instance_create_depth(xx, yy, 0, arg0);
    }
}
