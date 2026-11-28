function scr_unit_skill_aoe_zone(arg0, arg1, arg2, arg3 = scr_unit_target_is_ally)
{
    var _result = 0;
    
    with (arg0)
    {
        if (is_player())
            continue;
        
        var _pattern = scr_get_value_Dmap(arg2, "Pattern");
        var _AOE_width = scr_get_value_Dmap(arg2, "AOE_Width");
        var _AOE_len = scr_get_value_Dmap(arg2, "AOE_Len");
        var _from_start = !scr_get_value_Dmap(arg2, "is_moving_zone");
        
        if (arg2 == "Peacemaker")
        {
            _pattern = "circle";
            _AOE_width = 0;
            _AOE_len = 11;
            _from_start = true;
        }
        else if (arg2 == "Throw_Bee_Bomb")
        {
            _pattern = "circle";
            _AOE_width = 0;
            _AOE_len = 11;
            _from_start = false;
        }
        else if (arg2 == "Earth_Quake")
        {
            _pattern = "normal";
            _AOE_width = 0;
            _AOE_len = 15;
            _from_start = false;
        }
        
        var _points = scr_skill_aoe_zone(arg0.x, arg0.y, arg1.x, arg1.y, _pattern, _AOE_width, _AOE_len, _from_start);
        var _points_count = array_length(_points);
        var _posgrid = o_controller.posgrid;
        
        for (var i = 0; i < _points_count; i += 2)
        {
            var _x = _points[i];
            var _y = _points[i + 1];
            var _instance = ds_grid_get_ext(_posgrid, _x, _y, -4);
            
            if (arg3(_instance, id))
                _result++;
        }
    }
    
    return _result;
}

function scr_unit_skill_aoe_zone_enemy(arg0, arg1, arg2)
{
    return scr_unit_skill_aoe_zone(arg0, arg1, arg2, scr_unit_target_is_enemy);
}

function scr_unit_skill_aoe_zone_ally(arg0, arg1, arg2)
{
    return scr_unit_skill_aoe_zone(arg0, arg1, arg2, scr_unit_target_is_ally);
}

function scr_unit_skill_aoe_zone_caster(arg0, arg1, arg2)
{
    return scr_unit_skill_aoe_zone(arg0, arg1, arg2, function(arg0, arg1)
    {
        if (!instance_exists(arg0) || !instance_exists(arg1))
            return false;
        
        return arg0.id == arg1.id;
    });
}

function scr_unit_skill_aoe_zone_target(arg0, arg1, arg2)
{
    return scr_unit_skill_aoe_zone(arg0, arg1, arg2, function(arg0, arg1)
    {
        if (is_player(arg1.target))
            return is_player(arg0);
        
        if (!instance_exists(arg0) || !instance_exists(arg1))
            return false;
        
        return arg0.id == arg1.target;
    });
}

function scr_unit_skill_aoe_zone_broken_stuff(arg0, arg1, arg2)
{
    return scr_unit_skill_aoe_zone(arg0, arg1, arg2, function(arg0, arg1)
    {
        if (scr_is_can_broke(arg0))
            return true;
        
        return false;
    });
}

function scr_unit_skill_aoe_zone_array(arg0, arg1, arg2)
{
    global.__skill_aoe_zone_array = [];
    scr_unit_skill_aoe_zone(arg0, arg1, arg2, function(arg0, arg1)
    {
        if (!instance_exists(arg0))
            return false;
        
        array_push(global.__skill_aoe_zone_array, arg0);
        return true;
    });
    return global.__skill_aoe_zone_array;
}

function scr_skill_aoe_zone_test(arg0, arg1, arg2, arg3, arg4, arg5)
{
    with (arg0)
    {
        pointed = arg1;
        scr_skill_set_value(skill, "Pattern", arg2);
        AOE_Width = arg3;
        AOE_Len = arg4;
        is_moving = !arg5;
    }
}

function scr_skill_aoe_zone(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    var __aoe_zone_layer = function(arg0, arg1, arg2, arg3, arg4, arg5 = 45, arg6 = 1)
    {
        var _dx = dcos(arg3);
        var _dy = -dsin(arg3);
        array_push(arg0, round(arg1 + (_dx * arg6)) - arg1, round(arg2 + (_dy * arg6)) - arg2);
        var _l = arg6;
        
        for (var i = 1; i <= arg4; i++)
        {
            var _dir = arg3 + (i * arg5);
            _dx = dcos(_dir);
            _dy = -dsin(_dir);
            array_push(arg0, round(arg1 + (_dx * _l)) - arg1, round(arg2 + (_dy * _l)) - arg2);
            _dir = arg3 - (i * arg5);
            _dx = dcos(_dir);
            _dy = -dsin(_dir);
            array_push(arg0, round(arg1 + (_dx * _l)) - arg1, round(arg2 + (_dy * _l)) - arg2);
        }
    };
    
    var _result = [];
    
    if (arg4 == "line")
    {
        var _sx = arg0;
        var _sy = arg1;
        var _fx = arg2;
        var _fy = arg3;
        _sx = _sx div 26;
        _sy = _sy div 26;
        _fx = _fx div 26;
        _fy = _fy div 26;
        var _rx = _sx;
        var _ry = _sy;
        var _reached = false;
        
        repeat (arg6)
        {
            var _dx, _dy;
            
            if (!_reached)
            {
                _dx = sign(_fx - _rx);
                _dy = sign(_fy - _ry);
            }
            
            _rx += _dx;
            _ry += _dy;
            
            if (_rx == _fx && _ry == _fy)
                _reached = true;
            
            array_push(_result, _rx, _ry);
        }
    }
    
    var _start_offset = 0;
    
    if (arg4 == "pyramid_shift")
    {
        _start_offset = 1;
        arg4 = "pyramid";
    }
    
    if (arg4 == "pyramid")
    {
        if (arg7)
        {
            var _sx = arg0;
            var _sy = arg1;
            var _fx = arg2;
            var _fy = arg3;
            var _side = scr_side_point_target(_sx div 26, _sy div 26, _fx div 26, _fy div 26);
            _sx -= _side[0];
            _sy -= _side[1];
            
            if (scr_tile_distance_xy(arg0, arg1, _fx, _fy) > 1)
            {
                _fx += _side[0];
                _fy += _side[1];
            }
            
            var _dir = point_direction(arg0, arg1, _fx, _fy);
            _sx = _sx div 26;
            _sy = _sy div 26;
            _fx = _fx div 26;
            _fy = _fy div 26;
            _dir = ((_dir + 22.5) div 45) * 45;
            var _dx = dcos(_dir);
            var _dy = -dsin(_dir);
            var _dir_fix = min(abs(_dx), abs(_dy)) / 0.707;
            _dx = round(_dx);
            _dy = round(_dy);
            
            for (var i = _start_offset; i <= ((arg6 + _start_offset) - 1); i++)
            {
                var _x = _sx + (_dx * i);
                var _y = _sy + (_dy * i);
                _x = round(_x);
                _y = round(_y);
                array_push(_result, _x, _y);
                
                if (i > _start_offset)
                {
                    var _local_width = i - _start_offset;
                    var _sdir = _dir + 90 + (_dir_fix * 45);
                    var _sdx = dcos(_sdir);
                    var _sdy = -dsin(_sdir);
                    
                    for (var j = 1; j <= _local_width; j++)
                        array_push(_result, round(_x + (_sdx * j)), round(_y + (_sdy * j)));
                    
                    _sdir = _dir - 90 - (_dir_fix * 45);
                    _sdx = dcos(_sdir);
                    _sdy = -dsin(_sdir);
                    
                    for (var j = 1; j <= _local_width; j++)
                        array_push(_result, round(_x + (_sdx * j)), round(_y + (_sdy * j)));
                }
            }
        }
        else
        {
            arg4 = "normal";
            arg7 = false;
        }
    }
    
    if (arg4 == "five")
    {
        if (arg7)
        {
            var _sx = arg0;
            var _sy = arg1;
            var _fx = arg2;
            var _fy = arg3;
            var _side = scr_side_point_target(_sx div 26, _sy div 26, _fx div 26, _fy div 26);
            
            if (scr_tile_distance_xy(_sx, _sy, _fx, _fy) > 1)
            {
                _fx += _side[0];
                _fy += _side[1];
            }
            
            var _dir = point_direction(_sx, _sy, _fx, _fy);
            _sx = _sx div 26;
            _sy = _sy div 26;
            _fx = _fx div 26;
            _fy = _fy div 26;
            _dir = ((_dir + 22.5) div 45) * 45;
            var _points = [];
            __aoe_zone_layer(_points, _sx, _sy, _dir, 2);
            var _points_count = array_length(_points);
            
            for (var i = 0; i < _points_count; i += 2)
            {
                var _x = _sx + _points[i];
                var _y = _sy + _points[i + 1];
                array_push(_result, _x, _y);
            }
        }
        else
        {
            arg4 = "normal";
            arg7 = false;
        }
    }
    
    if (arg4 == "normal")
    {
        if (arg7)
        {
            var _sx = arg0;
            var _sy = arg1;
            var _fx = arg2;
            var _fy = arg3;
            var _side = scr_side_point_target(_sx div 26, _sy div 26, _fx div 26, _fy div 26);
            
            if (scr_tile_distance_xy(_sx, _sy, _fx, _fy) > 1)
            {
                _fx += _side[0];
                _fy += _side[1];
            }
            
            var _dir = point_direction(_sx, _sy, _fx, _fy);
            _sx = _sx div 26;
            _sy = _sy div 26;
            _fx = _fx div 26;
            _fy = _fy div 26;
            _dir = ((_dir + 22.5) div 45) * 45;
            var _points = [];
            var _add_count = 0;
            
            if (arg5 > 1)
                _add_count = 1;
            
            __aoe_zone_layer(_points, _sx, _sy, _dir, _add_count);
            var _points_count = array_length(_points);
            var _dx = round(dcos(_dir));
            var _dy = round(-dsin(_dir));
            
            for (var i = 0; i < arg6; i++)
            {
                for (var j = 0; j < _points_count; j += 2)
                {
                    var _x = _sx + _points[j] + (_dx * i);
                    var _y = _sy + _points[j + 1] + (_dy * i);
                    array_push(_result, _x, _y);
                }
            }
        }
        else
        {
            arg6 %= 10;
            var _radius = floor(arg6 / 2);
            var _sx = arg2;
            var _sy = arg3;
            _sx = _sx div 26;
            _sy = _sy div 26;
            var i = -_radius;
            
            while (i <= _radius)
            {
                var j = -_radius;
                
                while (j <= _radius)
                {
                    var _x = _sx + i;
                    var _y = _sy + j;
                    array_push(_result, _x, _y);
                    j++;
                }
                
                i++;
            }
        }
    }
    
    if (arg4 == "circle")
    {
        var _sx = arg0;
        var _sy = arg1;
        
        if (!arg7)
        {
            _sx = arg2;
            _sy = arg3;
        }
        
        _sx = _sx div 26;
        _sy = _sy div 26;
        var _radius = max(arg6 - 10, 0);
        var i = -_radius;
        
        while (i <= _radius)
        {
            var j = -_radius;
            
            while (j <= _radius)
            {
                if (i == 0 && j == 0)
                {
                }
                else
                {
                    array_push(_result, _sx + i, _sy + j);
                }
                
                j++;
            }
            
            i++;
        }
    }
    
    return _result;
}
