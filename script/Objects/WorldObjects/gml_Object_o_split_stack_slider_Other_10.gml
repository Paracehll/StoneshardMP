event_inherited();

if (instance_exists(itemID))
{
    if (value > 0)
    {
        var _objectIndex = itemID.object_index;
        var _owner = itemID.owner;
        var _has_owner, _town, _stolen_days, _stolen_days_stamp, _fresh, _is_execute;
        
        with (itemID)
        {
            _is_execute = ds_map_find_value(data, "is_execute");
            _fresh = ds_map_find_value(data, "Fresh");
            _has_owner = ds_map_find_value_ext(data, "HasOwner", -4);
            _town = ds_map_find_value_ext(data, "Town", "N/A");
            _stolen_days = ds_map_find_value_ext(data, "Stolen_Days", -4);
            _stolen_days_stamp = ds_map_find_value_ext(data, "Stolen_Days_Timestamp", -4);
        }
        
        if (itemID.can_stack)
        {
            itemID.stack -= value;
            
            if (itemID.stack == 0)
            {
                instance_destroy(itemID);
            }
            else
            {
                with (itemID)
                    scr_item_stack_build();
            }
        }
        else
        {
            with (itemID)
            {
                charge -= other.value;
                _objectIndex = new_item_array[charge - 1];
                var _id = scr_inventory_change_item_same(_objectIndex);
                
                if (_has_owner != -4)
                {
                    with (_id)
                        scr_item_crime_transfer(_has_owner, _town, _stolen_days, _stolen_days_stamp);
                }
                
                _objectIndex = new_item_array[other.value - 1];
            }
        }
        
        with (scr_guiCreateInteractive(_owner, _objectIndex))
        {
            owner = _owner;
            
            if (can_stack)
                stack = other.value;
            else
                charge = other.value;
            
            scr_item_select(true);
            event_perform(ev_alarm, 0);
            
            if (!__is_undefined(_fresh))
                ds_map_replace(data, "Fresh", _fresh);
            
            if (!__is_undefined(_is_execute))
                ds_map_replace(data, "is_execute", _is_execute);
            
            if (_has_owner != -4)
                scr_item_crime_transfer(_has_owner, _town, _stolen_days, _stolen_days_stamp);
            
            event_user(1);
        }
    }
}
