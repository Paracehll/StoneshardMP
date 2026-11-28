var _x = floodfill_x;
var _y = floodfill_y;
var _width = ds_grid_width(fogmap);
var _height = ds_grid_height(fogmap);

if (_x < 0 || _y < 0 || _x >= _width || _y >= _height)
    exit;

var _radius = math_round(distance);
var _radius_default = _radius;

with (o_player)
    _radius_default = VSN;

if (isLightingAlternative)
    _radius_default = _radius;

var _mask = fog_mask_get(_radius);
var _mask_2 = fog_mask_get(_radius_default);
var _mask_size = _mask.size;
var _mask_grid = _mask.grid;
var _mask_grid_2 = _mask_2.grid;
var _mask_center = _mask.center;
var _mask_center_2 = _mask_2.center;
var _losgrid = o_controller.wallgrid;
var _ext_wall_grid = o_controller.ext_wall_grid;
var _light_grid = global.__light_grid;
var _fog_tiles = fogTiles;
var _fog_map = fogmap;
ds_queue_clear(queue);
ds_queue_enqueue(queue, [_x, _y]);

while (ds_queue_size(queue) > 0)
{
    var _tile = ds_queue_dequeue(queue);
    var _last_x = _tile[0];
    var _last_y = _tile[1];
    ds_grid_set_ext(fogmap, _last_x, _last_y, 1);
    ds_list_add(drawFogTiles, _last_x, _last_y);
    var _check_x = _last_x + 1;
    var _check_y = _last_y;
    
    if (_check_x < _width)
    {
        var _mask_x = (_check_x - _x) + _mask_center;
        var _mask_y = (_check_y - _y) + _mask_center;
        var _mask_x_2 = (_check_x - _x) + _mask_center_2;
        var _mask_y_2 = (_check_y - _y) + _mask_center_2;
        
        if (_mask_x < _mask_size && ds_grid_get(fogmap, _check_x, _check_y) == 0 && (ds_grid_get(_mask_grid, _mask_x, _mask_y) || (ds_grid_get(_mask_grid_2, _mask_x_2, _mask_y_2) && ds_grid_get(_light_grid, _check_x, _check_y))))
        {
            var _wall_bottom = instance_position((_check_x + 0.5) * 26, (_check_y + 0.5) * 26, c_wall_bottom);
            var _ray_x = _check_x;
            var _ray_y = _check_y;
            
            with (_wall_bottom)
            {
                if (fogRayOffset)
                    _ray_y += 1;
            }
            
            _ray_x -= _x;
            _ray_y -= _y;
            var _ray_key = string(_ray_x) + "_" + string(_ray_y);
            
            if (!variable_struct_exists(ray_cache, _ray_key))
                variable_struct_set(ray_cache, _ray_key, scr_raycast_mod_array(0, 0, _ray_x, _ray_y, false, false, scr_raycast_mod_array_callback_cont));
            
            var _tiles = variable_struct_get(ray_cache, _ray_key);
            var _tiles_count = array_length(_tiles);
            var _tile_vis = true;
            
            for (var i = 0; i < _tiles_count; i += 2)
            {
                var _cell_x = _x + _tiles[i];
                var _cell_y = _y + _tiles[i + 1];
                var _cell = ds_grid_get(_losgrid, _cell_x, _cell_y);
                
                if (_cell & 1)
                {
                    _tile_vis = false;
                    break;
                }
            }
            
            if (_tile_vis)
            {
                ds_grid_set(fogmap, _check_x, _check_y, 1);
                ds_queue_enqueue(queue, [_check_x, _check_y]);
                var __cell = ds_grid_get(_ext_wall_grid, _check_x, _check_y);
                
                if (!instance_exists(__cell))
                {
                    var __wx = _x + 1;
                    var __wy = _y;
                    
                    if (__wx < _width)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x - 1;
                    __wy = _y;
                    
                    if (__wx >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y + 1;
                    
                    if (__wy < _height)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y - 1;
                    
                    if (__wy >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                }
                
                with (_wall_bottom)
                {
                    inFog = 1;
                    
                    if (fogCutSprite)
                        break;
                    
                    ds_grid_set(_fog_tiles, grid_x, grid_y - 1, 0);
                    
                    if (image_index != 1 && image_index != 2 && image_index != 9 && image_index != 10)
                    {
                        inFog = 2;
                        
                        if (fogCornerMod == 1)
                            ds_grid_set(_fog_tiles, grid_x + 1, grid_y - 1, 0);
                        else if (fogCornerMod == 2)
                            ds_grid_set(_fog_tiles, grid_x - 1, grid_y - 1, 0);
                    }
                }
            }
        }
    }
    
    _check_x = _last_x - 1;
    _check_y = _last_y;
    
    if (_check_x >= 0)
    {
        var _mask_x = (_check_x - _x) + _mask_center;
        var _mask_y = (_check_y - _y) + _mask_center;
        var _mask_x_2 = (_check_x - _x) + _mask_center_2;
        var _mask_y_2 = (_check_y - _y) + _mask_center_2;
        
        if (_mask_x >= 0 && ds_grid_get(fogmap, _check_x, _check_y) == 0 && (ds_grid_get(_mask_grid, _mask_x, _mask_y) || (ds_grid_get(_mask_grid_2, _mask_x_2, _mask_y_2) && ds_grid_get(_light_grid, _check_x, _check_y))))
        {
            var _wall_bottom = instance_position((_check_x + 0.5) * 26, (_check_y + 0.5) * 26, c_wall_bottom);
            var _ray_x = _check_x;
            var _ray_y = _check_y;
            
            with (_wall_bottom)
            {
                if (fogRayOffset)
                    _ray_y += 1;
            }
            
            _ray_x -= _x;
            _ray_y -= _y;
            var _ray_key = string(_ray_x) + "_" + string(_ray_y);
            
            if (!variable_struct_exists(ray_cache, _ray_key))
                variable_struct_set(ray_cache, _ray_key, scr_raycast_mod_array(0, 0, _ray_x, _ray_y, false, false, scr_raycast_mod_array_callback_cont));
            
            var _tiles = variable_struct_get(ray_cache, _ray_key);
            var _tiles_count = array_length(_tiles);
            var _tile_vis = true;
            
            for (var i = 0; i < _tiles_count; i += 2)
            {
                var _cell_x = _x + _tiles[i];
                var _cell_y = _y + _tiles[i + 1];
                var _cell = ds_grid_get(_losgrid, _cell_x, _cell_y);
                
                if (_cell & 1)
                {
                    _tile_vis = false;
                    break;
                }
            }
            
            if (_tile_vis)
            {
                ds_grid_set(fogmap, _check_x, _check_y, 1);
                ds_queue_enqueue(queue, [_check_x, _check_y]);
                var __cell = ds_grid_get(_ext_wall_grid, _check_x, _check_y);
                
                if (!instance_exists(__cell))
                {
                    var __wx = _x + 1;
                    var __wy = _y;
                    
                    if (__wx < _width)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x - 1;
                    __wy = _y;
                    
                    if (__wx >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y + 1;
                    
                    if (__wy < _height)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y - 1;
                    
                    if (__wy >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                }
                
                with (_wall_bottom)
                {
                    inFog = 1;
                    
                    if (fogCutSprite)
                        break;
                    
                    ds_grid_set(_fog_tiles, grid_x, grid_y - 1, 0);
                    
                    if (image_index != 1 && image_index != 2 && image_index != 9 && image_index != 10)
                    {
                        inFog = 2;
                        
                        if (fogCornerMod == 1)
                            ds_grid_set(_fog_tiles, grid_x + 1, grid_y - 1, 0);
                        else if (fogCornerMod == 2)
                            ds_grid_set(_fog_tiles, grid_x - 1, grid_y - 1, 0);
                    }
                }
            }
        }
    }
    
    _check_x = _last_x;
    _check_y = _last_y + 1;
    
    if (_check_y < _height)
    {
        var _mask_x = (_check_x - _x) + _mask_center;
        var _mask_y = (_check_y - _y) + _mask_center;
        var _mask_x_2 = (_check_x - _x) + _mask_center_2;
        var _mask_y_2 = (_check_y - _y) + _mask_center_2;
        
        if (_mask_y < _mask_size && ds_grid_get(fogmap, _check_x, _check_y) == 0 && (ds_grid_get(_mask_grid, _mask_x, _mask_y) || (ds_grid_get(_mask_grid_2, _mask_x_2, _mask_y_2) && ds_grid_get(_light_grid, _check_x, _check_y))))
        {
            var _wall_bottom = instance_position((_check_x + 0.5) * 26, (_check_y + 0.5) * 26, c_wall_bottom);
            var _ray_x = _check_x;
            var _ray_y = _check_y;
            
            with (_wall_bottom)
            {
                if (fogRayOffset)
                    _ray_y += 1;
            }
            
            _ray_x -= _x;
            _ray_y -= _y;
            var _ray_key = string(_ray_x) + "_" + string(_ray_y);
            
            if (!variable_struct_exists(ray_cache, _ray_key))
                variable_struct_set(ray_cache, _ray_key, scr_raycast_mod_array(0, 0, _ray_x, _ray_y, false, false, scr_raycast_mod_array_callback_cont));
            
            var _tiles = variable_struct_get(ray_cache, _ray_key);
            var _tiles_count = array_length(_tiles);
            var _tile_vis = true;
            
            for (var i = 0; i < _tiles_count; i += 2)
            {
                var _cell_x = _x + _tiles[i];
                var _cell_y = _y + _tiles[i + 1];
                var _cell = ds_grid_get(_losgrid, _cell_x, _cell_y);
                
                if (_cell & 1)
                {
                    _tile_vis = false;
                    break;
                }
            }
            
            if (_tile_vis)
            {
                ds_grid_set(fogmap, _check_x, _check_y, 1);
                ds_queue_enqueue(queue, [_check_x, _check_y]);
                var __cell = ds_grid_get(_ext_wall_grid, _check_x, _check_y);
                
                if (!instance_exists(__cell))
                {
                    var __wx = _x + 1;
                    var __wy = _y;
                    
                    if (__wx < _width)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x - 1;
                    __wy = _y;
                    
                    if (__wx >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y + 1;
                    
                    if (__wy < _height)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y - 1;
                    
                    if (__wy >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                }
                
                with (_wall_bottom)
                {
                    inFog = 1;
                    
                    if (fogCutSprite)
                        break;
                    
                    ds_grid_set(_fog_tiles, grid_x, grid_y - 1, 0);
                    
                    if (image_index != 1 && image_index != 2 && image_index != 9 && image_index != 10)
                    {
                        inFog = 2;
                        
                        if (fogCornerMod == 1)
                            ds_grid_set(_fog_tiles, grid_x + 1, grid_y - 1, 0);
                        else if (fogCornerMod == 2)
                            ds_grid_set(_fog_tiles, grid_x - 1, grid_y - 1, 0);
                    }
                }
            }
        }
    }
    
    _check_x = _last_x;
    _check_y = _last_y - 1;
    
    if (_check_y >= 0)
    {
        var _mask_x = (_check_x - _x) + _mask_center;
        var _mask_y = (_check_y - _y) + _mask_center;
        var _mask_x_2 = (_check_x - _x) + _mask_center_2;
        var _mask_y_2 = (_check_y - _y) + _mask_center_2;
        
        if (_mask_y >= 0 && ds_grid_get(fogmap, _check_x, _check_y) == 0 && (ds_grid_get(_mask_grid, _mask_x, _mask_y) || (ds_grid_get(_mask_grid_2, _mask_x_2, _mask_y_2) && ds_grid_get(_light_grid, _check_x, _check_y))))
        {
            var _wall_bottom = instance_position((_check_x + 0.5) * 26, (_check_y + 0.5) * 26, c_wall_bottom);
            var _ray_x = _check_x;
            var _ray_y = _check_y;
            
            with (_wall_bottom)
            {
                if (fogRayOffset)
                    _ray_y += 1;
            }
            
            _ray_x -= _x;
            _ray_y -= _y;
            var _ray_key = string(_ray_x) + "_" + string(_ray_y);
            
            if (!variable_struct_exists(ray_cache, _ray_key))
                variable_struct_set(ray_cache, _ray_key, scr_raycast_mod_array(0, 0, _ray_x, _ray_y, false, false, scr_raycast_mod_array_callback_cont));
            
            var _tiles = variable_struct_get(ray_cache, _ray_key);
            var _tiles_count = array_length(_tiles);
            var _tile_vis = true;
            
            for (var i = 0; i < _tiles_count; i += 2)
            {
                var _cell_x = _x + _tiles[i];
                var _cell_y = _y + _tiles[i + 1];
                var _cell = ds_grid_get(_losgrid, _cell_x, _cell_y);
                
                if (_cell & 1)
                {
                    _tile_vis = false;
                    break;
                }
            }
            
            if (_tile_vis)
            {
                ds_grid_set(fogmap, _check_x, _check_y, 1);
                ds_queue_enqueue(queue, [_check_x, _check_y]);
                var __cell = ds_grid_get(_ext_wall_grid, _check_x, _check_y);
                
                if (!instance_exists(__cell))
                {
                    var __wx = _x + 1;
                    var __wy = _y;
                    
                    if (__wx < _width)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x - 1;
                    __wy = _y;
                    
                    if (__wx >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y + 1;
                    
                    if (__wy < _height)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                    
                    __wx = _x;
                    __wy = _y - 1;
                    
                    if (__wy >= 0)
                    {
                        with (ds_grid_get(_ext_wall_grid, __wx, __wy))
                        {
                            if (image_index >= 14 && image_index <= 17)
                            {
                                ds_queue_enqueue(other.queue, [__wx, __wy]);
                                ds_grid_set(_fog_tiles, __wx, __wy, 0);
                                ds_grid_set(_fog_map, __wx, __wy, 1);
                            }
                        }
                    }
                }
                
                with (_wall_bottom)
                {
                    inFog = 1;
                    
                    if (fogCutSprite)
                        break;
                    
                    ds_grid_set(_fog_tiles, grid_x, grid_y - 1, 0);
                    
                    if (image_index != 1 && image_index != 2 && image_index != 9 && image_index != 10)
                    {
                        inFog = 2;
                        
                        if (fogCornerMod == 1)
                            ds_grid_set(_fog_tiles, grid_x + 1, grid_y - 1, 0);
                        else if (fogCornerMod == 2)
                            ds_grid_set(_fog_tiles, grid_x - 1, grid_y - 1, 0);
                    }
                }
            }
        }
    }
}

scr_fog_lighting_alternative();
