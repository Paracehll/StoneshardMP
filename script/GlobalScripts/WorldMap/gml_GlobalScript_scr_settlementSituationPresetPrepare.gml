function scr_settlementSituationPresetPrepare(arg0, arg1, arg2, arg3, arg4)
{
    var _situationsKeysArray = scr_globaltile_situations_get(arg0, arg1);
    var _situationsKeysArrayLength = array_length(_situationsKeysArray);
    var _situationsLayersInitArray = [];
    var _situationsLayersInitArrayLength = 0;
    var _situationsLayersDestroyArray = [];
    var _situationsLayersDestroyArrayLength = 0;
    var _roomLayersArray = layer_get_all();
    var _roomLayersArrayLength = array_length(_roomLayersArray);
    var _i = 0;
    
    repeat (_roomLayersArrayLength)
    {
        var _layerID = _roomLayersArray[_i];
        var _layerName = layer_get_name(_layerID);
        
        if (string_count("Situation_", _layerName) > 0)
            _i++;
        else
            array_delete(_roomLayersArray, _i, 1);
    }
    
    _roomLayersArrayLength = array_length(_roomLayersArray);
    
    for (_i = 0; _i < _roomLayersArrayLength; _i++)
    {
        var _situationLayerID = _roomLayersArray[_i];
        var _situationLayerName = layer_get_name(_situationLayerID);
        var _situationKey = array_get(string_split_custom(_situationLayerName, "_"), 1);
        
        if (scr_array_get_index(_situationsKeysArray, _situationKey) == -1)
        {
            array_push(_situationsLayersDestroyArray, _situationLayerName);
        }
        else
        {
            array_push(_situationsLayersInitArray, _situationLayerName);
            
            if (_situationKey == "fair")
                array_push(_situationsLayersDestroyArray, "Market");
            else if (_situationKey == "occultConsilium")
                array_push(_situationsLayersDestroyArray, "Misc");
        }
    }
    
    _situationsLayersInitArrayLength = array_length(_situationsLayersInitArray);
    _situationsLayersDestroyArrayLength = array_length(_situationsLayersDestroyArray);
    
    for (_i = 0; _i < _situationsLayersInitArrayLength; _i++)
    {
        var _situationLayerName = _situationsLayersInitArray[_i];
        var _situationLayerID = layer_get_id(_situationLayerName);
        
        if (_situationLayerID != -1)
        {
            var _layerInstancesArray = layer_get_all_elements(_situationLayerID);
            var _layerInstancesArrayLength = array_length(_layerInstancesArray);
            var _layerInstancesList = __dsDebuggerListCreate();
            
            for (var _j = 0; _j < _layerInstancesArrayLength; _j++)
            {
                var _instanceID = layer_instance_get_instance(_layerInstancesArray[_j]);
                
                if (instance_is(_instanceID, 9455))
                    ds_list_add(arg4, _instanceID);
                
                ds_list_add(_layerInstancesList, _instanceID);
            }
            
            ds_map_add_list(arg2, _situationLayerName, _layerInstancesList);
        }
    }
    
    for (_i = 0; _i < _situationsLayersDestroyArrayLength; _i++)
    {
        var _situationLayerName = _situationsLayersDestroyArray[_i];
        var _situationLayerID = layer_get_id(_situationLayerName);
        
        if (_situationLayerID != -1)
        {
            var _layerInstancesArray = layer_get_all_elements(_situationLayerID);
            var _layerInstancesArrayLength = array_length(_layerInstancesArray);
            var _layerInstancesList = __dsDebuggerListCreate();
            
            for (var _j = 0; _j < _layerInstancesArrayLength; _j++)
                ds_list_add(_layerInstancesList, layer_instance_get_instance(_layerInstancesArray[_j]));
            
            ds_map_add_list(arg3, _situationLayerName, _layerInstancesList);
        }
    }
}
