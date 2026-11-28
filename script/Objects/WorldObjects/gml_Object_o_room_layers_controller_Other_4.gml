var _locationTag = scr_locationGenerateTag();
var _roomTag = scr_locationRoomGenerateTag();
var _layersInitKeysArray = ds_map_keys_to_array(layersInitInstancesMap);
var _layersInitKeysArrayLength = array_length(_layersInitKeysArray);

for (var _i = 0; _i < _layersInitKeysArrayLength; _i++)
{
    var _layerName = _layersInitKeysArray[_i];
    var _layerID = layer_get_id(_layerName);
    var _layerInstancesList = ds_map_find_value_ext(layersInitInstancesMap, _layerName, -1);
    
    if (_layerInstancesList != -1)
    {
        scr_locationRoomStaticInstancesUpdatePresetTag(_layerInstancesList, "static", "room", _layerName);
        scr_locationRoomPresetLoaderCreate(_locationTag, _roomTag, _layerName);
        scr_locationRoomPresetSaverCreate(_locationTag, _roomTag, _layerName);
        __show_debug_message("[ROOM LAYERS CONTROLLER - " + object_get_name(object_index) + "] Layer \"" + _layerName + "\" inited and ready!");
    }
}

var _layersDestroyKeysArray = ds_map_keys_to_array(layersDestroyInstancesMap);
var _layersDestroyKeysArrayLength = array_length(_layersDestroyKeysArray);

for (var _i = 0; _i < _layersDestroyKeysArrayLength; _i++)
{
    var _layerName = _layersDestroyKeysArray[_i];
    var _layerID = layer_get_id(_layerName);
    var _layerInstancesList = ds_map_find_value_ext(layersDestroyInstancesMap, _layerName, -1);
    
    if (_layerInstancesList != -1)
    {
        var _layerInstancesListSize = ds_list_size(_layerInstancesList);
        
        for (var _j = 0; _j < _layerInstancesListSize; _j++)
        {
            with (ds_list_find_value(_layerInstancesList, _j))
            {
                if (object_is(object_index, 3804))
                    instance_destroy_enemy_not_execute();
                else
                    instance_destroy();
            }
        }
        
        layer_destroy(_layerID);
        scr_locationPresetDelete(_locationTag, _layerName);
        __show_debug_message("[ROOM LAYERS CONTROLLER - " + object_get_name(object_index) + "] Layer \"" + _layerName + "\" destroyed!");
    }
}

instance_destroy();
exit;
_layersInitKeysArray = ds_map_keys_to_array(layersInitCollisionsMap);
_layersInitKeysArrayLength = array_length(_layersInitKeysArray);

for (var _i = 0; _i < _layersInitKeysArrayLength; _i++)
{
    var _layerName = _layersInitKeysArray[_i];
    var _layerID = layer_get_id(_layerName);
    var _layerCollisionsList = ds_map_find_value_ext(layersInitCollisionsMap, _layerName, -1);
    
    if (_layerCollisionsList != -1)
    {
        var _layerCollisionsListSize = ds_list_size(_layerCollisionsList);
        
        for (var _j = 0; _j < _layerCollisionsListSize; _j++)
        {
            with (ds_list_find_value(_layerCollisionsList, _j))
                alarm[0] = -1;
        }
    }
}

alarm[0] = 4;
