with (o_player)
    lock_movement = false;

if (object_index != o_skill_repair_item_master)
    scr_skill_call_buff(2871, 5376);

if (delete_parent)
{
    var _parent = parent;
    
    if (!parent_is_instance)
        _parent = scr_search_inventory_instance_by_data(_parent);
    
    if (_parent == -4)
    {
        scr_characterStatsConsumUse(ds_map_find_value(parent, "idName"));
        
        if (is_change_duration)
            scr_duration_decrese_backpack(parent, 1);
    }
    else
    {
        with (_parent)
        {
            scr_characterStatsConsumUse();
            
            if (duration > 0)
            {
                var change;
                
                if (other.is_change_duration)
                {
                    var dur = ds_map_find_value(data, "Duration");
                    change = dur - 1;
                }
                else
                {
                    change = ds_map_find_value(data, "Duration");
                }
                
                if (change > 0)
                    ds_map_replace(data, "Duration", change);
                else
                    scr_item_destroy();
            }
            else if (!__is_undefined(charge))
            {
                charge--;
                
                if (charge < 1)
                    scr_item_destroy();
            }
            else
            {
                scr_item_destroy();
            }
            
            break;
        }
    }
}

play_cancel_sound = false;
event_user(15);
scr_allturn();
