function ctr_fog_raycast() constructor
{
    static circle_get = function(arg0)
    {
        arg0 = math_round(arg0);
        
        if (!ds_map_exists(cache, arg0))
            ds_map_set(cache, arg0, scr_bresenhamGenerateCirclePoints(arg0));
        
        return ds_map_find_value(cache, arg0);
    };
    
    static ray_get = function(arg0, arg1)
    {
        var _key = string(arg0) + "_" + string(arg1);
        
        if (!ds_map_exists(ray_cache, _key))
            ds_map_set(ray_cache, _key, scr_raycast_mod_array(0, 0, arg0, arg1, false));
        
        return ds_map_find_value(ray_cache, _key);
    };
    
    static raster = function(arg0, arg1)
    {
        if (arg0 == 0)
            exit;
        
        var _x = 0;
        var _y = arg0;
        var _radius_2 = arg0 * arg0;
        var i = -arg0;
        
        while (i <= arg0)
        {
            arg1(i, 0);
            i++;
        }
        
        while (_x <= _y)
        {
            if (((power(_x + 1, 2) + power(_y - 0.5, 2)) - _radius_2) > 0)
                _y--;
            
            _x++;
            var _rast = -_x;
            
            while (_rast <= _x)
            {
                arg1(_rast, _y);
                arg1(_rast, -_y);
                _rast++;
            }
            
            _rast = -_y;
            
            while (_rast <= _y)
            {
                arg1(_rast, _x);
                arg1(_rast, -_x);
                _rast++;
            }
        }
    };
    
    static mask_get = function(arg0)
    {
        if (!ds_map_exists(mask_cache, arg0))
        {
            var _diameter = arg0 * 2;
            var _size = _diameter + 2;
            
            if ((_size % 2) == 0)
                _size++;
            
            var _center = _size div 2;
            var _grid = __dsDebuggerGridCreate(_size, _size);
            global.fog_mask_data = 
            {
                center: _center,
                grid: _grid
            };
            ds_grid_clear(_grid, false);
            
            if (arg0 == 1)
            {
                for (var i = -1; i <= 1; i++)
                {
                    for (var j = -1; j <= 1; j++)
                        ds_grid_set(_grid, i + _center, j + _center, true);
                }
            }
            else
            {
                raster(arg0, function(arg0, arg1)
                {
                    arg0 += global.fog_mask_data.center;
                    arg1 += global.fog_mask_data.center;
                    ds_grid_set_ext(global.fog_mask_data.grid, arg0, arg1, true);
                });
            }
            
            ds_map_set(mask_cache, arg0, 
            {
                radius: arg0,
                size: _size,
                center: _center,
                grid: _grid
            });
        }
        
        return ds_map_find_value(mask_cache, arg0);
    };
    
    static circle_to_list = function(arg0, arg1, arg2, arg3)
    {
        var _mask = mask_get(arg2);
        var _size = _mask.size;
        var _grid = _mask.grid;
        arg0 = arg0 - arg2 - 1;
        arg1 = arg1 - arg2 - 1;
        
        for (var i = 0; i < _size; i++)
        {
            for (var j = 0; j < _size; j++)
            {
                if (ds_grid_get_ext(_grid, i, j, false))
                    ds_list_add(arg3, arg0 + i, arg1 + j);
            }
        }
        
        return arg3;
    };
    
    static floodfill = function(arg0, arg1, arg2, arg3, arg4)
    {
        losgrid = o_controller.wallgrid;
        fog_object = o_fogrender.id;
        ext_wall_grid = o_controller.ext_wall_grid;
        arg3 = math_round(arg3);
        var _mask = mask_get(arg3);
        ds_queue_clear(queue);
        var _width = ds_grid_width(arg2);
        var _height = ds_grid_height(arg2);
        ds_queue_enqueue(queue, [arg0, arg1]);
        
        while (ds_queue_size(queue) > 0)
        {
            var _tile = ds_queue_dequeue(queue);
            var _last_x = _tile[0];
            var _last_y = _tile[1];
            ds_grid_set_ext(arg2, _last_x, _last_y, 1);
            ds_list_add(arg4, _last_x, _last_y);
            floodfill_tile(_last_x + 1, _last_y, arg2, arg0, arg1, _width, _height, _mask);
            floodfill_tile(_last_x - 1, _last_y, arg2, arg0, arg1, _width, _height, _mask);
            floodfill_tile(_last_x, _last_y + 1, arg2, arg0, arg1, _width, _height, _mask);
            floodfill_tile(_last_x, _last_y - 1, arg2, arg0, arg1, _width, _height, _mask);
        }
    };
    
    static floodfill_tile = function(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    {
        if (ds_grid_get_ext(arg2, arg0, arg1, undefined) == 0 && ds_grid_get_ext(arg7.grid, (arg0 - arg3) + arg7.center, (arg1 - arg4) + arg7.center, false))
        {
            var _wall_bottom = instance_position((arg0 * 26) + 13, (arg1 * 26) + 13, c_wall_bottom);
            var _ray_x = arg0;
            var _ray_y = arg1;
            
            with (_wall_bottom)
            {
                if (fogRayOffset)
                    _ray_y += 1;
            }
            
            var _tiles = ray_get(_ray_x - arg3, _ray_y - arg4);
            var _count = array_length(_tiles);
            var _vis = true;
            
            for (var i = 0; i < _count; i++)
            {
                var _cell_x = arg3 + _tiles[i][0];
                var _cell_y = arg4 + _tiles[i][1];
                var _cell = ds_grid_get_ext(losgrid, _cell_x, _cell_y, 0);
                
                if (_cell & 1)
                {
                    _vis = false;
                    break;
                }
            }
            
            if (!_vis)
                exit;
            
            var _fog_obj = fog_object;
            var __cell = ds_grid_get_ext(ext_wall_grid, arg0, arg1);
            
            if (!instance_exists(__cell))
            {
                var __wx = arg0 + 1;
                var __wy = arg1;
                
                with (ds_grid_get_ext(ext_wall_grid, __wx, __wy))
                {
                    if (image_index >= 14 && image_index <= 17)
                    {
                        ds_queue_enqueue(other.queue, [__wx, __wy]);
                        ds_grid_set_ext(_fog_obj.fogTiles, __wx, __wy, 0);
                        ds_grid_set_ext(arg2, __wx, __wy, 1);
                    }
                }
                
                __wx = arg0 - 1;
                __wy = arg1;
                
                with (ds_grid_get_ext(ext_wall_grid, __wx, __wy))
                {
                    if (image_index >= 14 && image_index <= 17)
                    {
                        ds_queue_enqueue(other.queue, [__wx, __wy]);
                        ds_grid_set_ext(_fog_obj.fogTiles, __wx, __wy, 0);
                        ds_grid_set_ext(arg2, __wx, __wy, 1);
                    }
                }
                
                __wx = arg0;
                __wy = arg1 + 1;
                
                with (ds_grid_get_ext(ext_wall_grid, __wx, __wy))
                {
                    if (image_index >= 14 && image_index <= 17)
                    {
                        ds_queue_enqueue(other.queue, [__wx, __wy]);
                        ds_grid_set_ext(_fog_obj.fogTiles, __wx, __wy, 0);
                        ds_grid_set_ext(arg2, __wx, __wy, 1);
                    }
                }
                
                __wx = arg0;
                __wy = arg1 - 1;
                
                with (ds_grid_get_ext(ext_wall_grid, __wx, __wy))
                {
                    if (image_index >= 14 && image_index <= 17)
                    {
                        ds_queue_enqueue(other.queue, [__wx, __wy]);
                        ds_grid_set_ext(_fog_obj.fogTiles, __wx, __wy, 0);
                        ds_grid_set_ext(arg2, __wx, __wy, 1);
                    }
                }
            }
            
            with (_wall_bottom)
            {
                inFog = 1;
                
                if (fogCutSprite)
                    break;
                
                if (image_index != 1 && image_index != 2 && image_index != 9 && image_index != 10)
                {
                    inFog = 2;
                    ds_grid_set_ext(_fog_obj.fogTiles, grid_x, grid_y - 1, 0);
                    
                    if (fogCornerMod == 1)
                        ds_grid_set_ext(_fog_obj.fogTiles, grid_x + 1, grid_y - 1, 0);
                    else if (fogCornerMod == 2)
                        ds_grid_set_ext(_fog_obj.fogTiles, grid_x - 1, grid_y - 1, 0);
                }
            }
            
            ds_grid_set_ext(arg2, arg0, arg1, 1);
            ds_queue_enqueue(queue, [arg0, arg1]);
        }
    };
    
    static destroy = function()
    {
        ds_queue_destroy(queue);
        cache = __dsDebuggerMapDestroy(cache);
        ray_cache = __dsDebuggerMapDestroy(ray_cache);
        var _keys = ds_map_keys_to_array(mask_cache);
        var _keys_count = array_length(_keys);
        
        for (var i = 0; i < _keys_count; i++)
            __dsDebuggerGridDestroy(ds_map_find_value(mask_cache, array_get(_keys, i)).grid);
        
        mask_cache = __dsDebuggerMapDestroy(mask_cache);
        return -4;
    };
    
    cache = __dsDebuggerMapCreate();
    ray_cache = __dsDebuggerMapCreate();
    mask_cache = __dsDebuggerMapCreate();
    queue = ds_queue_create();
    losgrid = -4;
    fog_object = -4;
    ext_wall_grid = -4;
}
