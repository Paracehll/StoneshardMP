function scr_actionsLogGetDirection(arg0, arg1)
{
    static _directionsArray = ["east", "northeast", "north", "northwest", "west", "southwest", "south", "southeast"];
    
    var _directionKey = "N/A";
    
    if (instance_exists(arg0) && instance_exists(arg1))
    {
        var _direction = point_direction(arg0.grid_x, arg0.grid_y, arg1.grid_x, arg1.grid_y);
        var _directionIndex = ((_direction + 22.5) % 360) div 45;
        _directionKey = array_get_ext(_directionsArray, _directionIndex, "N/A");
    }
    
    return ds_map_find_value_ext(global.actionsLogDirections, _directionKey, "N/A");
}
