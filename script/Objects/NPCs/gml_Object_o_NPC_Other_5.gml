if (global.locationX != global.playerGridX || global.locationY != global.playerGridY)
{
    if (global.floor_counter == 0)
    {
        if (scr_instance_exists_in_list(1913) && !scr_dialogue_is_first_talk("npc_contract_prisoner_surface"))
            scr_npc_set_global_info("floor_counter", -100);
    }
}

if (array_length(target_array) > 0)
{
    var _globalData = scr_npc_get_global_data(id_name, village_xy[0], village_xy[1]);
    
    if (_globalData != -4)
    {
        if (myfloor_counter == ds_map_find_value(_globalData, "current_floor"))
        {
            if (!instance_exists(target_array[0]) || !instance_exists(target_array[3]))
            {
                __show_debug_message(id_name);
            }
            else
            {
                var _target = target_array[3];
                var _target_array_size = array_length(target_array);
                
                for (var i = 0; i < _target_array_size; i++)
                {
                    var _posible_target = target_array[i];
                    
                    if (instance_exists(_posible_target))
                    {
                        if (_posible_target.image_index == 1 && _posible_target.target_tag == ds_map_find_value(_globalData, "next_floor"))
                        {
                            _target = _posible_target;
                            break;
                        }
                    }
                }
                
                var _distance = scr_tile_distance(id, _target);
                _distance = clamp(_distance, 1, 10);
                scr_npc_set_global_info("transfer_delay", _distance);
            }
        }
        
        if (state == "transition")
            scr_npc_set_global_info("new_room_turns", new_room_turns, _globalData);
    }
}
