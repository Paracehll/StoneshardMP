function scr_projectile_scan_tiles(arg0, arg1, arg2 = id, arg3 = false)
{
    var _instances = [];
    var _raycast_array = scr_raycast_mod_array(x div 26, y div 26, math_floor(arg0 / 26), math_floor(arg1 / 26));
    var _lenght = array_length(_raycast_array);
    
    for (var i = 0; i < _lenght; i++)
    {
        var _x = _raycast_array[i][0];
        var _y = _raycast_array[i][1];
        
        if (!__is_undefined(_x) && !__is_undefined(_y))
        {
            _x = _x * 26;
            _y = _y * 26;
            var _inst = scr_tile_get_instance(_x, _y, 0, 0);
            
            if (!__is_undefined(_inst))
            {
                if (!instance_exists(_inst))
                    _inst = -4;
                
                if (arg3)
                {
                    if (instance_is(_inst, 3804))
                        _inst = -4;
                }
                
                if (_inst > 0)
                {
                    if (scr_can_be_broken(_inst))
                    {
                        if (_inst != arg2 && scr_stuff_visible(x, y, _inst))
                            array_push(_instances, _inst);
                    }
                }
            }
        }
    }
    
    return _instances;
}
