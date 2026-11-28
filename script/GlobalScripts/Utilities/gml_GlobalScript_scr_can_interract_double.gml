function scr_can_interract_double(arg0, arg1, arg2)
{
    if (instance_exists(o_player))
    {
        var dx = abs(grid_x - argument[0].grid_x);
        var dy = abs(grid_y - argument[0].grid_y);
        return dx < (1 + arg1 + (1 * (image_xscale == other.image_xscale))) && dy < (1 + arg1) && ds_grid_get_line_sum(o_controller.wallgrid, grid_x, grid_y, argument[0].grid_x, argument[0].grid_y) <= arg2;
    }
}
