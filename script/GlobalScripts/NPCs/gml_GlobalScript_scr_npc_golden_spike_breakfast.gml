function scr_npc_golden_spike_breakfast()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        var _t = (ds_map_find_value(global.timeDataMap, "months") * 30) + ds_map_find_value(global.timeDataMap, "days");
        random_set_seed((global.seed + (_t * 48271)) % 2147483647);
        scr_inventory_add_item(choose(1384, 988, 552, 955, 263, 1342));
        randomize();
    }
    
    with (owner)
    {
        state = "idle";
        scr_update_FSM_NPC();
        state = "move_to_work";
        ds_map_replace(data, "Breakfast_Timestamp", scr_timeGetTimestamp());
    }
    
    scr_globaltile_set("Breakfast_Available", false);
    scr_close_dialog();
    
    with (o_cutscene_controller)
        event_user(1);
}

function scr_npc_golden_spike_breakfast_start()
{
    with (o_npc_maid01gs)
    {
        if (scr_npc_golden_spike_breakfast_check())
        {
            if (is_sleeping)
                event_user(7);
            
            var _x = scr_round_cell(delivery_start.x) + 13;
            var _y = scr_round_cell(delivery_start.y) + 13;
            scr_npc_set_global_info("current_floor", "T2");
            scr_invis_disable_npc(false, [_x, _y]);
            
            with (o_cutscene_controller)
                event_user(0);
            
            step = 1;
            
            with (instance_create_depth(x, y, 0, o_npc_walk_controller))
            {
                owner = other.id;
                target = other.jail_target;
                completion_callback = scr_dialogue_start;
                animation_sprite = 7378;
            }
        }
        else
        {
            ds_map_replace(data, "Breakfast_Timestamp", scr_timeGetTimestamp());
            scr_globaltile_set("Breakfast_Available", false);
        }
    }
}

function scr_npc_golden_spike_breakfast_check()
{
    if (room != r_tavern_GoldenSpikeInn1floor && scr_innkeeper_is_rent_active())
    {
        with (o_npc_maid01gs)
        {
            var _time = ds_map_find_value(data, "Breakfast_Timestamp");
            return (ds_map_find_value(global.timeDataMap, "hours") >= 6 && ds_map_find_value(global.timeDataMap, "hours") < 16) && (__is_undefined(_time) || scr_timeGetPassed(_time, 3) >= 1);
        }
    }
    
    return false;
}
