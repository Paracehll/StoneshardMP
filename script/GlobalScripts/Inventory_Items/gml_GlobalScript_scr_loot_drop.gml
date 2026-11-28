function scr_loot_drop(arg0, arg1, arg2, arg3 = true, arg4 = "dynamic", arg5 = "drop", arg6 = "default")
{
    var _coords = findFreeTile(arg0, arg1);
    var _instance = -4;
    
    if (arg3)
        _instance = instance_create_depth(arg0, arg1, 0, arg2);
    else
        _instance = arg2;
    
    if (instance_exists(_instance))
    {
        scr_locationRoomEntityGenerateType(_instance, arg4);
        scr_locationRoomEntityGenerateTag(_instance, arg5);
        scr_locationRoomEntityGeneratePresetTag(_instance, arg6);
        
        with (_instance)
        {
            targ_x = _coords.x + 13 + random_range(-5, 5);
            targ_y = _coords.y + 13 + random_range(-5, 5);
            speed = 8;
            gravity = 0.6;
            direction = 90;
        }
        
        with (o_loot_collector)
        {
            if (_instance.object_index != o_coin)
                array_push(loot_array, _instance);
        }
        
        return _instance;
    }
    else
    {
        return -4;
    }
}

function findFreeTile(arg0, arg1)
{
    var i = 100;
    var _roundedX = scr_round_cell(arg0);
    var _roundedY = scr_round_cell(arg1);
    var _xx, _yy;
    
    while (true)
    {
        _xx = _roundedX;
        _yy = _roundedY;
        
        while (_xx == _roundedX && _yy == _roundedY)
        {
            _xx = _roundedX + choose(-26, 26, 0);
            _yy = _roundedY + choose(-26, 26, 0);
        }
        
        i--;
        
        if (astar_get_cell(o_controller.newgrid, _xx div 26, _yy div 26) == 0)
            break;
        
        if (i <= 0)
        {
            _xx = _roundedX;
            _yy = _roundedY;
            break;
        }
    }
    
    return 
    {
        x: _xx,
        y: _yy
    };
}
