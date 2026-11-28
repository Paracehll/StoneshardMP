function scr_fog_lighting_alternative()
{
    if (isLightingAlternative)
    {
        var _width = ds_grid_width(fogmap);
        var _height = ds_grid_height(fogmap);
        var _player_current_vsn = 0;
        var _player_vsn = 0;
        var _player_x = -1;
        var _player_y = -1;
        var _losgrid = o_controller.wallgrid;
        var _flags = 1;
        
        with (o_player)
        {
            _player_vsn = VSN;
            _player_current_vsn = currentVSN;
            _player_x = x div 26;
            _player_y = y div 26;
        }
        
        var _light_grid_array = global.__light_grid_player_nearest;
        var _count = global.__light_grid_player_nearest_index;
        
        for (var i = 0; i < _count; i++)
        {
            var _instance = _light_grid_array[i];
            
            if (!instance_exists(_instance) && !scr_instanceExistsCulled(_instance))
                continue;
            
            if (!_instance.light_is_active)
                continue;
            
            var _lx = _instance.x div 26;
            var _ly = _instance.y div 26;
            var _lradius = _instance.light_radius;
            var _distance = point_distance(_lx, _ly, _player_x, _player_y);
            var _circle = scr_circle_array_get(_lradius, global.__fogMaskCache);
            var _circle_count = array_length(_circle);
            
            for (var j = 0; j < _circle_count; j += 2)
            {
                var _fx = _lx + _circle[j];
                var _fy = _ly + _circle[j + 1];
                
                if (_fx < 0 || _fy < 0 || _fx >= _width || _fy >= _height)
                    continue;
                
                if (ds_grid_get(fogmap, _fx, _fy) == 1)
                    continue;
                
                var _subdistance = point_distance(_fx, _fy, _player_x, _player_y);
                
                if (_subdistance > _player_vsn)
                    continue;
                
                var _raycache = scr_raycast_cache_get(_player_x, _player_y, _fx, _fy);
                var _raycount = array_length(_raycache);
                var _raycast_result = true;
                
                for (var k = 0; k < _raycount; k += 2)
                {
                    var _check_x = _player_x + _raycache[k];
                    var _check_y = _player_y + _raycache[k + 1];
                    
                    if (ds_grid_get(_losgrid, _check_x, _check_y) & _flags)
                    {
                        _raycast_result = false;
                        break;
                    }
                }
                
                if (_raycast_result)
                {
                    ds_grid_set(fogmap, _fx, _fy, 1);
                    ds_list_add(drawFogTiles, _fx, _fy);
                }
            }
        }
    }
}
