function scr_pat_prototype(arg0, arg1, arg2 = 0, arg3 = 0)
{
    var h = (arg0 div 26) + arg2;
    var v = (arg1 div 26) + arg3;
    var occupied = false;
    
    if (astar_get_cell(o_controller.newgrid, h, v, false) == -1)
        occupied = true;
    
    return occupied;
}
