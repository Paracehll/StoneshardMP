function scr_create_smth_repeat(arg0, arg1, arg2, arg3)
{
    var i = 0;
    var mass;
    
    repeat (arg0)
    {
        var xx = arg1 + random_range(-13, 26);
        var yy = arg2 + 26 + 13 + random_range(-13, 13);
        mass[i] = scr_create_grid_smth(xx, yy, arg3);
        i++;
    }
    
    return mass;
}
