function scr_locationRoomEntityMarksSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        duration = ds_map_find_value_ext(arg1, "duration", 0);
        is_execute = ds_map_find_value_ext(arg1, "is_execute", 0);
        
        if (object_is(object_index, 7931))
        {
            locate = ds_map_find_value_ext(arg1, "locate", locate);
            is_disarm = ds_map_find_value_ext(arg1, "is_disarm", is_disarm);
            faction_key = ds_map_find_value_ext(arg1, "faction_key", faction_key);
            visible = locate;
            image_alpha = locate;
            event_user(9);
        }
        else if (duration > 0)
        {
            duration++;
        }
        
        if (object_is(object_index, 5681))
        {
            activation_duration = ds_map_find_value_ext(arg1, "activation_duration", activation_duration);
            is_activate = ds_map_find_value_ext(arg1, "is_activate", is_activate);
        }
        
        if (restore_target)
        {
            var _target_position = ds_map_find_value_ext(arg1, "target_position", "");
            
            if (_target_position != "")
            {
                _target_position = string_split_custom(_target_position, "/");
                target = scr_instance_find(scr_round_cell(real(_target_position[0])) + 13, scr_round_cell(real(_target_position[1])) + 13);
                
                if (target == -4)
                    target = 5376;
            }
        }
        
        if (restore_owner)
        {
            var _owner_position = ds_map_find_value_ext(arg1, "owner_position", "");
            
            if (_owner_position != "")
            {
                _owner_position = string_split_custom(_owner_position, "/");
                owner = scr_instance_find(scr_round_cell(real(_owner_position[0])) + 13, scr_round_cell(real(_owner_position[1])) + 13);
                
                if (owner == -4)
                    owner = 5376;
            }
        }
        
        if (roomEntityType != "static")
        {
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", y);
        }
    }
}
