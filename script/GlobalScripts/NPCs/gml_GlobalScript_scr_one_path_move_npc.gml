function scr_one_path_move_npc(arg0)
{
    var grid = astar_get_cell(o_controller.newgrid, argument[0].x / 26, argument[0].y / 26);
    
    if (grid == -1)
        scr_collision_clear(o_controller.newgrid, argument[0].x / 26, argument[0].y / 26, false);
    
    scr_selfcell_swap(0, id);
    var tpath = path_add();
    var _xx = ((argument[0].x div 26) * 26) + 13;
    var _yy = ((argument[0].y div 26) * 26) + 13;
    
    if (astar_grid_path(o_controller.newgrid, tpath, x, y, _xx, _yy, 1))
        scr_turn_npc(path_get_point_x(tpath, 1), path_get_point_y(tpath, 1));
    
    scr_selfcell_swap(1, id);
    path_delete(tpath);
    
    if (grid == -1)
        scr_collision_add(o_controller.newgrid, argument[0].x / 26, argument[0].y / 26, 1000000, true, -4);
}
