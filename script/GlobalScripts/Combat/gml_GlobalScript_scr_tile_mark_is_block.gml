function scr_tile_mark_is_block(arg0, arg1)
{
    return (position_meeting(arg0, arg1, o_wall_parent) && scr_pat_prototype(arg0, arg1, 0, 0)) || ds_grid_get_ext(o_controller.wallgrid, arg0 div 26, arg1 div 26);
}
