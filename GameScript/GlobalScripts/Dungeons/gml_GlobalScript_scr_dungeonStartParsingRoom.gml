function scr_dungeonStartParsingRoom(arg0, arg1, arg2)
{
    var _objectTypeGet = function(arg0, arg1 = 0)
    {
        var _iDGet = function(arg0)
        {
            switch (arg0)
            {
                case 1:
                case -3:
                    return "south";
                    break;
                
                case 2:
                case -2:
                    return "west";
                    break;
                
                case 3:
                case -1:
                    return "east";
                    break;
                
                case 0:
                case -4:
                default:
                    return "north";
                    break;
            }
        };
        
        switch (arg0)
        {
            case "o_roomConnectTriggerSmall":
            case "o_roomConnectTriggerBig":
            case "o_roomConnectTriggerMidle":
            case "o_roomConnectTriggerBigCave":
                return _iDGet(arg1);
                break;
        }
        
        if (arg0 == "o_crypt_boss_injector")
            return "Boss";
        
        var _id = __asset_get_index(arg0);
        var _parentType = [[7036, "Container"], [4073, "Wall"], [4063, "Wall"], [4066, "Wall"], [5469, "Decoration"], [3672, "Decoration"], [6321, "Decal"], [9495, "Door"], [650, "Trigger"], [3633, "Enter"], [703, "Exit"], [3343, "Boss"]];
        var _size = array_length(_parentType);
        
        for (var i = 0; i < _size; i++)
        {
            var _element = _parentType[i];
            
            if (object_is_ancestor(_id, _element[0]))
                return _element[1];
        }
        
        return "Unknow";
    };
    
    var _connectorsArray = array_create(0);
    var _tileList = __dsDebuggerListCreate();
    var _roomGrid = __dsDebuggerGridCreate(arg1, arg2);
    var _tileType = "Null";
    var _roomMap = ds_map_find_value(global.presets_map_dungeon, arg0);
    var _layersList = ds_map_find_value(_roomMap, "layers");
    
    for (var i = 0; i < arg1; i++)
    {
        for (var j = 0; j < arg2; j++)
            ds_grid_set(_roomGrid, i, j, [_tileType, i, j, __dsDebuggerListCreate()]);
    }
    
    var _size = ds_list_size(_layersList);
    
    for (var i = 0; i < _size; i++)
    {
        var _layerMap = ds_list_find_value(_layersList, i);
        var _instancesOnLayerList = ds_map_find_value(_layerMap, "instances");
        
        if (__is_undefined(_instancesOnLayerList))
            continue;
        
        var _layersSize = ds_list_size(_instancesOnLayerList);
        
        for (var k = 0; k < _layersSize; k++)
        {
            var _instanceDataMap = ds_list_find_value(_instancesOnLayerList, k);
            var _rawX = ds_map_find_value(_instanceDataMap, "x");
            var _rawY = ds_map_find_value(_instanceDataMap, "y");
            var _x = _rawX div 26;
            var _y = _rawY div 26;
            var _localX = _rawX - (_x * 26);
            var _localY = _rawY - (_y * 26);
            var _imageIndex = ds_map_find_value(_instanceDataMap, "imageIndex");
            var _scaleX = ds_map_find_value(_instanceDataMap, "scaleX");
            var _scaleY = ds_map_find_value(_instanceDataMap, "scaleY");
            var _objectName = ds_map_find_value(_instanceDataMap, "obj");
            var _objectType = _objectTypeGet(_objectName, _imageIndex);
            
            if (_x > (arg1 - 1))
                _localX = _localX + ((_x - (arg1 - 1)) * 26);
            
            if (_y > (arg2 - 1))
                _localY = _localY + ((_y - (arg2 - 1)) * 26);
            
            if (_rawX < 0)
                _localX = _rawX;
            
            if (_rawY < 0)
                _localY = _rawY;
            
            var _grid_x = clamp(_x, 0, arg1 - 1);
            var _grid_y = clamp(_y, 0, arg2 - 1);
            _tileType = array_get(ds_grid_get(_roomGrid, _grid_x, _grid_y), UnknownEnum.Value_0);
            _scaleX = __is_undefined(_scaleX) ? 1 : _scaleX;
            _scaleY = __is_undefined(_scaleY) ? 1 : _scaleY;
            var _arrayId = array_length(_connectorsArray);
            
            switch (_objectName)
            {
                case "o_roomConnectTriggerSmall":
                    array_push(_connectorsArray, new ctr_connectorStruct(_arrayId, _grid_x, _grid_y, _objectType, "small", false));
                    break;
                
                case "o_roomConnectTriggerBig":
                    array_push(_connectorsArray, new ctr_connectorStruct(_arrayId, _grid_x, _grid_y, _objectType, "big", false));
                    break;
                
                case "o_roomConnectTriggerBigCave":
                    array_push(_connectorsArray, new ctr_connectorStruct(_arrayId, _grid_x, _grid_y, _objectType, "bigCave", false));
                    break;
                
                case "o_roomConnectTriggerMidle":
                    array_push(_connectorsArray, new ctr_connectorStruct(_arrayId, _grid_x, _grid_y, _objectType, "mid", false));
                    break;
                
                case "o_wall_crypt_bottom":
                case "o_wall_fortress_bottom":
                case "o_wall_proselyte_bottom":
                case "o_wall_church_bottom":
                case "o_wall_church_bottom_wood":
                    _tileType = (_tileType != "DestroyerTag") ? "Collision" : _tileType;
                    break;
                
                case "o_wall_proselyte":
                case "o_wall_fortress":
                case "o_wall_crypt":
                case "o_wall_church":
                    break;
                
                case "o_free_place":
                case "o_hut_wall":
                    _tileType = (_objectName == "o_free_place") ? "Free" : "Collision";
                    
                    if (_scaleX < 0)
                    {
                        _scaleX = abs(_scaleX);
                        _localX = 0;
                        _x = _x - _scaleX;
                        _grid_x = clamp(_x, 0, arg1 - 1);
                    }
                    
                    if (_scaleY < 0)
                    {
                        _scaleY = abs(_scaleY);
                        _localY = 0;
                        _y = _y - _scaleY;
                        _grid_y = clamp(_y, 0, arg2 - 1);
                    }
                    
                    for (var _h = 0; _h < _scaleX; _h++)
                    {
                        for (var _k = 0; _k < _scaleY; _k++)
                        {
                            var _insideTile = ds_grid_get(_roomGrid, _grid_x + _h, _grid_y + _k);
                            
                            if (is_array(_insideTile) && (_insideTile[UnknownEnum.Value_0] == "Null" || (_tileType == "Collision" && _insideTile[UnknownEnum.Value_0] == "Free")))
                            {
                                array_set(_insideTile, UnknownEnum.Value_0, _tileType);
                                array_set(_insideTile, UnknownEnum.Value_1, _grid_x + _h);
                                array_set(_insideTile, UnknownEnum.Value_2, _grid_y + _k);
                            }
                        }
                    }
                    
                    break;
                
                case "o_mob_point":
                    _tileType = (_tileType != "DestroyerTag") ? "MobSpawner" : _tileType;
                    break;
                
                case "o_objectDestroyer":
                    _tileType = "DestroyerTag";
                    break;
                
                case "o_trap_marker_1x1":
                    _tileType = "Trap";
                    break;
                
                case "o_trap_marker_1x2":
                case "o_trap_marker_1x3":
                case "o_trap_marker_2x1":
                case "o_trap_marker_3x1":
                    break;
            }
            
            if (_objectType == "Enter")
                _tileType = "Enter";
            
            if (_objectType == "Exit")
                _tileType = "Exit";
            
            if (_objectType == "Boss")
                _tileType = "Boss";
            
            var _tile = ds_grid_get(_roomGrid, _grid_x, _grid_y);
            
            if (_tileType != "Null")
                array_set(_tile, UnknownEnum.Value_0, _tileType);
            
            array_set(_tile, UnknownEnum.Value_1, _grid_x);
            array_set(_tile, UnknownEnum.Value_2, _grid_y);
            ds_list_add(_tile[UnknownEnum.Value_3], new ctr_objectStruct(_objectName, _localX, _localY, _imageIndex, _scaleX, _scaleY, _objectType));
        }
    }
    
    for (var i = 0; i < arg1; i++)
    {
        for (var j = 0; j < arg2; j++)
        {
            var _tile = ds_grid_get(_roomGrid, i, j);
            var objectListSize = ds_list_size(_tile[UnknownEnum.Value_3]);
            var objectsArray = array_create(objectListSize);
            
            for (var k = 0; k < objectListSize; k++)
                objectsArray[k] = ds_list_find_value(_tile[UnknownEnum.Value_3], k);
            
            _tile[UnknownEnum.Value_3] = __dsDebuggerListDestroy(_tile[UnknownEnum.Value_3]);
            var _tileStruct = new ctr_tileStruct(_tile[UnknownEnum.Value_0], _tile[UnknownEnum.Value_1], _tile[UnknownEnum.Value_2], objectsArray);
            ds_list_add(_tileList, _tileStruct);
        }
    }
    
    _roomGrid = __dsDebuggerGridDestroy(_roomGrid);
    var _tilesArray = scr_list_copy_to_array(_tileList);
    _tileList = __dsDebuggerListDestroy(_tileList);
    return [_tilesArray, _connectorsArray];
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
