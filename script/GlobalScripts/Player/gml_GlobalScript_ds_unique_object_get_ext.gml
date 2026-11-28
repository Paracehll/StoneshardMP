function ds_unique_object_get_ext(arg0, arg1 = true)
{
    if (global.uniqueElementTemp == -4)
    {
        var _arraySize = array_length(ds_map_find_value(global.uniqueElement, arg0));
        global.uniqueElementTemp = array_create(_arraySize);
        array_copy(global.uniqueElementTemp, 0, ds_map_find_value(global.uniqueElement, arg0), 0, _arraySize);
    }
    
    var _uniqueElementTempSize = array_length(global.uniqueElementTemp);
    
    if (_uniqueElementTempSize == 0)
    {
        if (arg1)
        {
            var _uniqueElementSize = array_length(ds_map_find_value(global.uniqueElement, arg0));
            
            if (_uniqueElementSize == 0)
                array_copy(ds_map_find_value(global.uniqueElement, arg0), 0, ds_map_find_value(global.uniqueElementArhive, arg0), 0, array_length(ds_map_find_value(global.uniqueElementArhive, arg0)));
            
            array_copy(global.uniqueElementTemp, 0, ds_map_find_value(global.uniqueElement, arg0), 0, array_length(ds_map_find_value(global.uniqueElement, arg0)));
            
            if (instance_exists(o_dungeon_controller))
            {
                var _floorRoomsList = o_dungeon_controller.floorRoomsList;
                _uniqueElementSize = array_length(global.uniqueElementTemp);
                var _floorRoomsListSize = ds_list_size(_floorRoomsList);
                var i = _uniqueElementSize - 1;
                
                while (i >= 0)
                {
                    var _roomName = global.uniqueElementTemp[i].Name;
                    
                    for (var j = 0; j < _floorRoomsListSize; j++)
                    {
                        var _floorRoom = ds_list_find_value(_floorRoomsList, j);
                        
                        if (_roomName == _floorRoom.Name)
                            array_delete(global.uniqueElementTemp, i, 1);
                    }
                    
                    i--;
                }
            }
            
            _uniqueElementSize = array_length(global.uniqueElementTemp);
            
            if (_uniqueElementSize == 0)
                return -4;
        }
        else
        {
            return -4;
        }
    }
    
    var _rnd = array_length(global.uniqueElementTemp) - 1;
    var _rndIndex = irandom(_rnd);
    var _object = global.uniqueElementTemp[_rndIndex];
    array_delete(global.uniqueElementTemp, _rndIndex, 1);
    return _object;
}
