function scr_path_filter_not_broken()
{
    var _xx = argument[0];
    var _yy = argument[1];
    var _targetX = argument[2];
    var _targetY = argument[3];
    var interract = false;
    
    if (scr_is_ground(_targetX, _targetY) == -1)
        return false;
    
    var _inst = scr_tile_get_instance(_targetX, _targetY, 0, 0);
    
    if (scr_can_be_broken(_inst))
        return true;
    
    interract = scr_path_filter_simple(_xx, _yy, _targetX, _targetY);
    return interract;
}
