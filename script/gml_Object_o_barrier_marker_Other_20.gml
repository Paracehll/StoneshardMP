if (!instance_exists(target))
{
    if (isTargetFromCollision)
    {
        with (instance_place(x, y, targetObject))
            other.target = id;
    }
    
    with (targetObject)
    {
        if (xstart == other.targetX && ystart == other.targetY)
        {
            other.target = id;
            break;
        }
    }
}

var _placelist = placelist;
var _count = array_length(_placelist);
var _x = x div 26;
var _y = y div 26;

with (target)
{
    var _target_x = x div 26;
    var _target_y = y div 26;
    var _count_prev = array_length(placelist);
    
    for (var i = 0; i < _count_prev; i += 2)
    {
        var _prev_x = _target_x + placelist[i];
        var _prev_y = _target_y + placelist[i + 1];
        
        with (o_controller)
        {
            if (ds_grid_get_ext(posgrid, _prev_x, _prev_y, -4) == other)
                ds_grid_set_ext(posgrid, _prev_x, _prev_y, -4);
        }
    }
    
    placelist = -4;
    check_interaction = false;
    placelist_offset = -4;
    placelist_offset = [0, 0];
    
    for (var i = 0; i < _count; i += 2)
    {
        _placelist[i] = (_x + _placelist[i]) - _target_x;
        _placelist[i + 1] = (_y + _placelist[i + 1]) - _target_y;
    }
    
    script_execute_ext(scr_barrier_fill_cells_simple, _placelist);
}

instance_destroy();
