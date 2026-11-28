function scr_caravanLoaderBiomeRemove(arg0)
{
    var _timer = get_timer();
    var _areaInstancesList = areaInstancesList;
    var _biomeInstancesList = biomeInstancesList;
    __dsDebuggerListClear(_areaInstancesList);
    room_pack_include_layer(arg0);
    room_pack_include_layer(arg0 + "_BiomeMarker");
    room_pack_store_instances(_areaInstancesList);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    var _areaInstancesListSize = ds_list_size(_areaInstancesList);
    var _biomeInstancesListSize = ds_list_size(_biomeInstancesList);
    
    if (_areaInstancesListSize == 0)
        exit;
    
    for (var _i = 0; _i < _areaInstancesListSize; _i++)
    {
        var _areaInstanceID = ds_list_find_value(_areaInstancesList, _i);
        
        with (_areaInstanceID)
        {
            var _borderLeft = x;
            var _borderTop = y;
            var _borderRight = _borderLeft + sprite_width;
            var _borderBottom = _borderTop + sprite_height;
            var _j = 0;
            
            with (instance_create_depth(x, y, -11990, o_barrierFadeCollision))
            {
                sprite_index = other.sprite_index;
                image_xscale = other.image_xscale;
                image_yscale = other.image_yscale;
            }
            
            repeat (_biomeInstancesListSize)
            {
                var _biomeInstanceID = ds_list_find_value(_biomeInstancesList, _j);
                var _biomeInstanceDestroy = false;
                
                with (_biomeInstanceID)
                {
                    if (point_in_rectangle(x, y, _borderLeft, _borderTop, _borderRight, _borderBottom))
                        _biomeInstanceDestroy = true;
                }
                
                if (_biomeInstanceDestroy)
                {
                    if (instance_is(_biomeInstanceID, 813))
                        scr_locationRoomEntityStuffInstanceDestroy(_biomeInstanceID);
                    else
                        instance_destroy(_biomeInstanceID);
                    
                    ds_list_delete(_biomeInstancesList, _j);
                }
                else
                {
                    _j++;
                }
            }
        }
        
        instance_destroy(_areaInstanceID);
    }
    
    global.biomeRemoveTimer += (get_timer() - _timer);
}
