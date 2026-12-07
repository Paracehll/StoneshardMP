if (equipped && !is_open && scr_check_ammunition_type())
{
    var _loot_list = ds_map_find_value(data, "lootList");
    var _size = ds_list_size(_loot_list);
    
    if (_size > 1)
    {
        var _current_item = ds_list_find_value(_loot_list, 0);
        var _current_item_id = ds_list_find_value(_current_item, 0);
        var _current_item_cell = ds_list_find_value(_current_item, 3);
        var _current_item_container = ds_list_find_value(_current_item, 2);
        var _order_size = array_length(ammo_order);
        var _order_index = 0;
        
        for (var i = 0; i < _order_size; i++)
        {
            if (ammo_order[i] == _current_item_id)
            {
                _order_index = i;
                break;
            }
        }
        
        for (var step = 1; step < _order_size; step++)
        {
            var _next_id = ammo_order[(_order_index + step) % _order_size];
            
            for (var i = 1; i < _size; i++)
            {
                if (ds_list_find_value(ds_list_find_value(_loot_list, i), 0) == _next_id)
                {
                    var _item = ds_list_find_value(_loot_list, i);
                    var _item_cell = ds_list_find_value(_item, 3);
                    var _item_container = ds_list_find_value(_item, 2);
                    ds_list_set(_current_item, 3, _item_cell);
                    ds_list_set(_item, 3, _current_item_cell);
                    
                    if (_item_container != _current_item_container)
                    {
                        ds_list_set(_current_item, 2, _item_container);
                        ds_list_set(_item, 2, _current_item_container);
                    }
                    
                    ds_list_set(_loot_list, 0, ds_list_find_value(_loot_list, i));
                    ds_list_set(_loot_list, i, _current_item);
                    step = _order_size;
                    break;
                }
            }
        }
        
        if (object_is(object_index, 1560))
            scr_sort_sling_quiver(_loot_list, cells_x_size * 2);
        else
            scr_sort_item_in_container(_loot_list);
        
        var _item_list = ds_list_find_value(_loot_list, 0);
        var _idName = string_delete(ds_list_find_value(_item_list, 0), 1, 6);
        var _name = ds_map_find_value_ext(global.consum_name, _idName, _idName);
        scr_actionsLog("ammoSwitch", [scr_actionsLogGetName(5376), scr_colorTextStringColorTagApply(_name, "~w~")]);
        _size = ds_list_size(_loot_list);
        
        for (var i = 0; i < _size; i++)
            ds_list_mark_as_list(_loot_list, i);
        
        scr_atr_calc(5376);
        
        with (o_character_panel)
            event_user(10);
    }
}
