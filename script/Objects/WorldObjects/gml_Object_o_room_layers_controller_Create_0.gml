layersNamesPrefix = "N/A";
layersNamesInitList = __dsDebuggerListCreate();
layersNamesDestroyList = __dsDebuggerListCreate();
layersInitInstancesMap = __dsDebuggerMapCreate();
layersInitCollisionsMap = __dsDebuggerMapCreate();
layersDestroyInstancesMap = __dsDebuggerMapCreate();
layersDestroyCollisionsMap = __dsDebuggerMapCreate();
event_user(0);
var _roomLayersArray = layer_get_all();
var _roomLayersArrayLength = array_length(_roomLayersArray);
var _i = 0;

repeat (_roomLayersArrayLength)
{
    var _layerID = _roomLayersArray[_i];
    var _layerName = layer_get_name(_layerID);
    
    if (string_starts_with(_layerName, layersNamesPrefix) || ds_list_find_index(layersNamesInitList, _layerName) != -1 || ds_list_find_index(layersNamesDestroyList, _layerName) != -1)
        _i++;
    else
        array_delete(_roomLayersArray, _i, 1);
}

_roomLayersArrayLength = array_length(_roomLayersArray);

for (_i = 0; _i < _roomLayersArrayLength; _i++)
{
    var _layerID = _roomLayersArray[_i];
    var _layerName = layer_get_name(_layerID);
    
    if (_layerID != -1)
    {
        var _layerInstancesArray = layer_get_all_elements(_layerID);
        var _layerInstancesArrayLength = array_length(_layerInstancesArray);
        var _layerInstancesList = __dsDebuggerListCreate();
        var _layerCollisionsList = __dsDebuggerListCreate();
        
        for (var _j = 0; _j < _layerInstancesArrayLength; _j++)
        {
            var _instanceID = layer_instance_get_instance(_layerInstancesArray[_j]);
            
            if (instance_is(_instanceID, 9455))
                ds_list_add(_layerCollisionsList, _instanceID);
            else
                ds_list_add(_layerInstancesList, _instanceID);
        }
        
        if (ds_list_find_index(layersNamesInitList, _layerName) != -1)
        {
            ds_map_add_list(layersInitInstancesMap, _layerName, _layerInstancesList);
            ds_map_add_list(layersInitCollisionsMap, _layerName, _layerCollisionsList);
        }
        else
        {
            ds_map_add_list(layersDestroyInstancesMap, _layerName, _layerInstancesList);
            ds_map_add_list(layersDestroyCollisionsMap, _layerName, _layerCollisionsList);
        }
    }
}
