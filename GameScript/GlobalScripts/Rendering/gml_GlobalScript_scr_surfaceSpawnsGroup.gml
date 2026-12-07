function scr_surfaceSpawnsGroup(arg0, arg1, arg2, arg3 = "Any")
{
    var _spawnsList = global.surface_spawn_list;
    var _spawnsListSize = ds_list_size(_spawnsList);
    
    repeat (1000)
    {
        for (var _i = 0; _i < _spawnsListSize; _i++)
        {
            var _spawnMap = ds_list_find_value(_spawnsList, _i);
            
            if (arg0 == ds_map_find_value(_spawnMap, "slot"))
            {
                if (ds_map_find_value(_spawnMap, "faction") == arg3 || ds_map_find_value(_spawnMap, "faction") == "Any" || arg3 == "Any")
                {
                    if (ds_list_find_index(ds_map_find_value(_spawnMap, "tierList"), arg1) != -1)
                    {
                        if (ds_list_find_index(ds_map_find_value(_spawnMap, "biomesList"), arg2) != -1 || ds_list_find_index(ds_map_find_value(_spawnMap, "biomesList"), "Any") != -1 || arg2 == "Any")
                        {
                            if (scr_chance_value(ds_map_find_value(_spawnMap, "chance")))
                            {
                                __show_debug_message("CHANCED | " + json_encode(_spawnMap));
                                return _spawnMap;
                            }
                        }
                    }
                }
            }
        }
    }
}

function scr_surfaceSpawnSlotCreate(arg0, arg1)
{
    var _spawnMap = scr_surfaceSpawnsGroup(arg0, spawnTier, arg1);
    var _mobSlotList = ds_map_find_value(_spawnMap, "enemiesList");
    var _borderSize = 260;
    var _isValidCoordinates = false;
    
    while (!_isValidCoordinates)
    {
        _isValidCoordinates = true;
        var _ind = (irandom(ds_list_size(placelist) - 1) div 2) * 2;
        _xx = ds_list_find_value(placelist, _ind);
        _yy = ds_list_find_value(placelist, _ind + 1);
        
        with (c_questplace)
        {
            if (point_distance(x, y, _xx, _yy) < destroy_radius)
            {
                _isValidCoordinates = false;
                break;
            }
        }
    }
    
    var _xx = clamp(_xx, _borderSize, room_width - _borderSize);
    var _yy = clamp(_yy, _borderSize, room_width - _borderSize);
    
    if (ds_map_find_value(_spawnMap, "faction") == "Brigand")
    {
        if (scr_chance_value(100))
        {
            var _list = __dsDebuggerListCreate();
            
            with (o_roadBanditSpawner)
                ds_list_add(_list, id);
            
            if (!ds_list_empty(_list))
            {
                ds_list_shuffle(_list);
                var _index = ds_list_find_value(_list, 0);
                _xx = _index.x;
                _yy = _index.y;
                instance_destroy(_index);
            }
            
            _list = __dsDebuggerListDestroy(_list);
        }
    }
    
    for (var i = 0; i < ds_list_size(_mobSlotList); i++)
    {
        var _slotArray = ds_list_find_value(_mobSlotList, i);
        var _spawnedMobString = ds_list_find_value(_slotArray, irandom(ds_list_size(_slotArray) - 1));
        
        repeat (30)
        {
            var _xTarget = _xx + (irandom_range(-1, 1) * 26);
            var _yTarget = _yy + (irandom_range(-1, 1) * 26);
            
            if (scr_enemy_create(_xTarget, _yTarget, scr_FindMobByTag(_spawnedMobString, ds_map_find_value(_spawnMap, "faction"), irandom_range(spawnTierMin, spawnTierMax), "", "Any", true)))
                break;
        }
    }
}
