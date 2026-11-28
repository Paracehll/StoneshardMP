__show_debug_message("[ROOM LAYERS CONTROLLER - " + object_get_name(object_index) + "] Collisions \"" + _layerName + "\" are set!");
var _layersInitKeysArray = ds_map_keys_to_array(layersInitCollisionsMap);
var _layersInitKeysArrayLength = array_length(_layersInitKeysArray);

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
            {
                with (instance_create_depth(x, y, -11990, o_empty_object))
                {
                    visible = true;
                    sprite_index = other.sprite_index;
                    image_xscale = other.image_xscale;
                    image_yscale = other.image_yscale;
                }
                
                event_perform(ev_alarm, 0);
            }
        }
    }
}

instance_destroy();
