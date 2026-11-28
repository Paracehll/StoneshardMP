var _x = x div 26;
var _y = y div 26;
var _chest_id = id;

with (o_controller)
{
    if (ds_grid_get_ext(posgrid, _x, _y, -4) == _chest_id)
        ds_grid_set_ext(posgrid, _x, _y, -4);
}

script_execute_ext(barrier_fill_cells_script, placelist);
