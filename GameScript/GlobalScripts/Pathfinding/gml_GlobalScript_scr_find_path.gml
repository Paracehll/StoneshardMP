function scr_find_path(arg0, arg1, arg2)
{
    scr_selfcell_swap(0);
    t_path = path_add();
    var _path = astar_grid_path(o_controller.newgrid, t_path, o_player.x, o_player.y, arg0, arg1, 1, 0);
    
    if (instance_exists(o_player) && _path)
        ds_list_add(arg2, t_path);
    
    scr_selfcell_swap(1);
}
