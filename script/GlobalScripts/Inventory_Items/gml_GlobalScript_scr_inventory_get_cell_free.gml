function scr_inventory_get_cell_free(arg0, arg1 = id, arg2 = -4)
{
    var _cell = -4;
    
    with (arg1)
    {
        if (arg2 == -4)
            arg2 = scr_inventory_get_containers(arg0, arg1);
        
        var _cellContainersArrayLength = array_length(arg2);
        
        for (var _i = 0; _i < _cellContainersArrayLength; _i++)
        {
            _cell = scr_inventory_container_get_cell_free(arg2[_i], id, !instance_is(arg0, 4749) && !instance_is(arg0, 2464));
            
            if (_cell != -4)
                break;
        }
    }
    
    return _cell;
}
