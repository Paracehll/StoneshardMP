function scr_item_helm_toggle_visor(arg0 = id, arg1 = true)
{
    with (arg0)
    {
        i_index_shift = !i_index_shift;
        ds_map_replace(data, "index_shift", i_index_shift);
        
        if (arg1)
        {
            if (i_index_shift)
            {
                audio_play_sound(snd_grand_bacinet_open, 3, 0);
                scr_actionsLog("visorUp", [scr_actionsLogGetName(5376)]);
            }
            else
            {
                audio_play_sound(snd_grand_bacinet_close, 3, 0);
                scr_actionsLog("visorDown", [scr_actionsLogGetName(5376)]);
            }
        }
        
        if (visorSwitch != "1")
        {
            var _idName = i_index_shift ? visorSwitch : idName;
            scr_item_attributes_set(false, _idName);
            isOpen = scr_weapon_array_get_simple("IsOpen", _idName);
            var _char_array = scr_hoversGetEnchantedAttributes();
            var _curse_list = ds_map_find_value(data, "Curse");
            
            if (!__is_undefined(_curse_list))
            {
                var _size = ds_list_size(_curse_list);
                
                for (var i = 0; i < _size; i += 2)
                    array_push(_char_array, ds_list_find_value(_curse_list, i), ds_list_find_value(_curse_list, i + 1));
            }
            
            var _lenght = array_length(_char_array);
            
            for (var i = 0; i < _lenght; i += 2)
            {
                var _key = _char_array[i];
                var _current_value = ds_map_find_value(data, _key);
                
                if (__is_undefined(_current_value))
                    ds_map_add(data, _key, _char_array[i + 1]);
                else
                    ds_map_replace(data, _key, _current_value + _char_array[i + 1]);
            }
            
            with (o_player)
                stats_is_change = true;
            
            if (arg1)
                scr_allturn();
        }
    }
    
    with (o_db_crowbar)
        event_user(6);
}
