function scr_isNearTree(arg0, arg1)
{
    var _nearTree = false;
    
    with (o_controller)
        _nearTree = ds_grid_get_ext(treesGrid, arg0, arg1) >= 1;
    
    return _nearTree;
}
