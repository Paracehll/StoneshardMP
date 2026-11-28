function scr_radialAOE()
{
    var array;
    array[0] = ds_grid_get_ext(o_controller.posgrid, grid_x + 1, grid_y);
    array[1] = ds_grid_get_ext(o_controller.posgrid, grid_x + 1, grid_y + 1);
    array[2] = ds_grid_get_ext(o_controller.posgrid, grid_x, grid_y + 1);
    array[3] = ds_grid_get_ext(o_controller.posgrid, grid_x - 1, grid_y + 1);
    array[4] = ds_grid_get_ext(o_controller.posgrid, grid_x - 1, grid_y);
    array[5] = ds_grid_get_ext(o_controller.posgrid, grid_x - 1, grid_y - 1);
    array[6] = ds_grid_get_ext(o_controller.posgrid, grid_x, grid_y - 1);
    array[7] = ds_grid_get_ext(o_controller.posgrid, grid_x + 1, grid_y - 1);
    return array;
}
