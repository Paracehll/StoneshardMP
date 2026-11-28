function scr_glmap_drawDebug(arg0, arg1, arg2 = 1, arg3 = true, arg4 = 25, arg5 = 25)
{
    var map = ds_grid_get(global.terrainGrid, arg0, arg1);
    var size = scr_getTrueMapSize(map);
    var _height = size * arg2 * 10;
    var _width = 150 * arg2;
    var _x, _y;
    
    if (arg3)
    {
        _x = mouse_x + 25;
        _y = mouse_y;
        
        if ((mouse_x div 52) > (global.worldWidth - 6))
            _x = _x - _width;
        
        if ((mouse_y div 52) > (global.worldHeight - 6))
            _y = _y - _height;
    }
    else
    {
        _x = arg4 + sprite_width + 15;
        _y = (arg5 + (sprite_height / 2)) - (_height / 2);
    }
    
    scr_hoversDrawBoard(_x - 10, _y - 10, _width + 10, _height + 10);
    size = ds_map_size(map);
    var key = ds_map_find_first(map);
    var line = 0;
    
    for (var i = 0; i < size; i++)
    {
        var result = string(ds_map_find_value(map, key));
        
        if (key == "SpriteLayers")
            result = "[...]";
        
        if (key == "SpawnerSettings")
            result = "";
        
        if (key == "Preset")
            result = ds_map_find_value(map, key);
        
        if (__is_undefined(key))
            continue;
        
        scr_drawText(_x, _y + line, string(key) + ": " + result, 16777215, 0, 0, global.f_dmg, 0.5 * arg2);
        line += (10 * arg2);
        
        if (key == "SpawnerSettings")
        {
            var _map = ds_map_find_value(map, key);
            var _size = ds_map_size(_map);
            var _key = ds_map_find_first(_map);
            
            for (var j = 0; j < _size; j++)
            {
                var _result = string(ds_map_find_value(_map, _key));
                scr_drawText(_x + 15, _y + line, string(_key) + ": " + _result, 16777215, 0, 0, global.f_dmg, 0.5 * arg2);
                _key = ds_map_find_next(_map, _key);
                line += (10 * arg2);
            }
        }
        
        key = ds_map_find_next(map, key);
    }
}
