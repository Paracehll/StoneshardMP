function scr_loadContainerContent(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (variable_global_exists("__smh_scr_loadContainerContent"))
    {
        if (global.__smh_scr_loadContainerContent)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_loadContainerContent", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = -4;
    
    if (arg3 == undefined)
        arg3 = -4;
    
    if (arg4 == undefined)
        arg4 = false;
    
    if (arg5 == undefined)
        arg5 = true;
    
    var _id = -4;
    
    if (arg3 == -4)
        arg3 = scr_container_create(arg1, global.guiBaseContainerSideCenter, false);
    
    with (arg3)
    {
        if (arg2 != -4)
        {
            shift_x = arg2[0];
            container_size = arg2[1];
            sprite_index = scr_adaptiveMenusGetSprite(arg2[2]);
            contentType = other.contentType;
            button_shift = other.button_shift;
        }
        
        if (arg5)
            event_user(0);
        
        var _size = ds_list_size(arg0);
        
        for (var j = 0; j < _size; j++)
        {
            var list = ds_list_find_value(arg0, j);
            var _item_id = ds_list_find_value(list, 0);
            var _asset = -1;
            
            if (is_string(_item_id))
                __show_debug_message("string | " + string(j) + " item id: " + string(_item_id) + " index: " + string(__asset_get_index(_item_id)));
            else
                __show_debug_message("index | " + string(j) + " item id: " + string(_item_id) + " string: " + string(object_get_name(_item_id)));
            
            if (is_string(_item_id))
            {
                _asset = __asset_get_index(_item_id);
                
                if (_asset != -1)
                    _item_id = _asset;
            }
            else
            {
                _asset = _item_id;
            }
            
            var _item = -4;
            
            if (!is_real(_item_id))
            {
                _item = scr_inventory_add_weapon(_item_id, -4, false, arg4, false);
            }
            else
            {
                if (!object_is_ancestor(_asset, o_inv_slot))
                {
                    _id = ds_map_find_value(ds_list_find_value(list, 1), "idName");
                    
                    if (__is_undefined(_id))
                        continue;
                    
                    _id = string_replace(_id, " notId", "");
                    _id = "o_inv_" + _id;
                    _asset = __asset_get_index(_id);
                    
                    if (_asset != -1)
                        _item_id = _asset;
                    else
                        continue;
                }
                
                if (object_get_sprite(_item_id))
                    _item = scr_inventory_add_item(_item_id, id, ds_list_find_value(list, 6), false, -4, arg4);
            }
            
            with (_item)
            {
                var _name = ds_map_find_value(data, "Name");
                data = __dsDebuggerMapDestroy(data);
                data = ds_map_clone(ds_list_find_value(list, 1));
                
                if (is_real(_item_id))
                {
                    if (!__is_undefined(_name))
                        ds_map_replace(data, "Name", _name);
                }
                
                if (!arg4)
                {
                    var _cell = scr_inventory_container_get_cell_by_index(arg3, ds_list_find_value(list, 2), ds_list_find_value(list, 3));
                    __show_debug_message(string(_cell) + " | " + string(ds_list_find_value(list, 2)) + " | " + string(ds_list_find_value(list, 3)));
                    
                    if (_cell != -4)
                        scr_item_attach_to_cell(id, _cell);
                    else
                        scr_inventory_add(arg3, id);
                }
                
                is_new = false;
                
                if (is_real(_item_id))
                {
                    i_index = ds_list_find_value(list, 4);
                    stack = ds_list_find_value(list, 6);
                }
                else
                {
                    scr_inventory_get_weapon_number(_item_id);
                }
                
                event_perform(ev_alarm, 0);
            }
        }
        
        if (object_is(object_index, 4753))
            event_user(14);
        
        if (object_is(object_index, 2229))
        {
            with (o_trade_inventory)
                event_user(2);
        }
    }
    
    return arg3;
}
