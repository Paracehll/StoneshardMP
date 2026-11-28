if (!is_vision_blocking)
    exit;

var _door_id = id;
var _grid_x = x div 26;
var _grid_y = y div 26;

with (o_controller)
{
    with (ds_grid_get_ext(posgrid, _grid_x, _grid_y, -4))
    {
        if (instance_is(id, 5473))
            _door_id.is_see_blocked = true;
    }
}

if (instance_exists(o_controller))
{
    if (is_see_blocked)
    {
        wallgrid_add(x div 26, (y div 26) - 1, 1);
        wallgrid_add(x div 26, y div 26, 1);
        size = "large";
        mask_index = s_door_hor_closed;
    }
    else
    {
        wallgrid_remove(x div 26, (y div 26) - 1, 1);
        wallgrid_remove(x div 26, y div 26, 1);
        size = "tiny";
        mask_index = s_door_hor;
    }
}
