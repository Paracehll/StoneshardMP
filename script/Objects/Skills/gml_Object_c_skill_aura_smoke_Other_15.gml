var _grid_x = x div 26;
var _grid_y = y div 26;

with (o_controller)
{
    var _pos_instance = ds_grid_get_ext(posgrid, _grid_x, _grid_y, -4);
    var _los_clear = true;
    
    if (instance_exists(_pos_instance))
    {
        if (object_is_ancestor(_pos_instance.object_index, o_door_parent))
        {
            if (scr_door_is_closed(_pos_instance))
                _los_clear = false;
        }
    }
    
    if (_los_clear)
        wallgrid_remove(_grid_x, _grid_y, 1);
    
    ds_grid_set(markgrid, _grid_x, _grid_y, -4);
}

is_deleting = true;
