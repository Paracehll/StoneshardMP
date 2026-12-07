function scr_create_grid_smth(arg0, arg1, arg2)
{
    if (!scr_pat_prototype(arg0, arg1, 0, 0))
    {
        var child = instance_create_depth(arg0, arg1, 0, arg2);
        return child;
    }
}
