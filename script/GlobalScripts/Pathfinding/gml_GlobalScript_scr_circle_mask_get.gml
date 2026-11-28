function scr_circle_mask_get(arg0, arg1)
{
    arg0 = math_round(arg0);
    arg0 = max(0, arg0);
    var _key = string(int64(arg0));
    
    if (!variable_struct_exists(arg1, _key))
    {
        var _diameter = arg0 * 2;
        var _size = _diameter + 16;
        
        if ((_diameter % 2) == 0)
            _size++;
        
        var _center = _size div 2;
        var _grid = __dsDebuggerGridCreate(_size, _size);
        ds_grid_clear(_grid, false);
        
        if (arg0 == 1)
        {
            for (var i = -1; i <= 1; i++)
            {
                for (var j = -1; j <= 1; j++)
                    ds_grid_set(_grid, i + _center, j + _center, true);
            }
        }
        else if (arg0 > 0)
        {
            var _x = 0;
            var _y = arg0;
            var _radius2 = arg0 * arg0;
            var i = -arg0;
            
            while (i <= arg0)
            {
                ds_grid_set_ext(_grid, i + _center, _center, true);
                i++;
            }
            
            while (_x <= _y)
            {
                if (((power(_x + 1, 2) + power(_y - 0.5, 2)) - _radius2) > 0)
                    _y--;
                
                _x++;
                var _rast = -_x;
                
                while (_rast <= _x)
                {
                    ds_grid_set_ext(_grid, _rast + _center, _y + _center, true);
                    ds_grid_set_ext(_grid, _rast + _center, -_y + _center, true);
                    _rast++;
                }
                
                _rast = -_y;
                
                while (_rast <= _y)
                {
                    ds_grid_set_ext(_grid, _rast + _center, _x + _center, true);
                    ds_grid_set_ext(_grid, _rast + _center, -_x + _center, true);
                    _rast++;
                }
            }
        }
        
        var _array = [];
        
        for (var i = 0; i < _size; i++)
        {
            for (var j = 0; j < _size; j++)
            {
                if (ds_grid_get(_grid, i, j))
                    array_push(_array, i - _center, j - _center);
            }
        }
        
        variable_struct_set(arg1, _key, 
        {
            radius: arg0,
            size: _size,
            center: _center,
            grid: _grid,
            array: _array
        });
    }
    
    return variable_struct_get(arg1, _key);
}
