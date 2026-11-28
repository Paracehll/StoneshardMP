function scr_npc_contract_save(arg0)
{
    var _npc = ds_map_find_value(arg0, "Save_NPC");
    
    if (is_string(_npc))
        _npc = __asset_get_index(_npc);
    
    if (_npc && object_is_ancestor(_npc, o_NPC))
    {
        scr_dialogue_set_first_talk(true, "npc_contract_prisoner_surface");
        
        if (ds_map_find_value(arg0, "isComplete") == 0)
        {
            with (_npc)
            {
                scr_npc_set_global_info("is_quest", 1);
                
                if (state != "KO")
                    scr_invis_enable_npc();
                
                scr_npc_delete_global_info("floor_counter");
                scr_npc_delete_global_info("state_move_to_exit");
                return true;
            }
        }
        else if (instance_exists(_npc))
        {
            with (_npc)
            {
                if (scr_npc_get_global_info("is_quest"))
                {
                    if (state != "KO")
                        state = "idle";
                    
                    scr_npc_set_global_info("is_quest", false);
                    scr_npc_delete_global_info("floor_counter");
                    scr_npc_delete_global_info("state_move_to_exit");
                    return true;
                }
            }
        }
        else
        {
            with (instance_create_depth(x, y, 0, _npc))
            {
                event_perform(ev_alarm, 1);
                scr_npc_set_global_info("is_quest", false);
                scr_npc_set_global_info("state", "idle");
                scr_npc_delete_global_info("floor_counter");
                scr_npc_delete_global_info("state_move_to_exit");
                state = "idle";
                instance_destroy_enemy_not_execute();
                return true;
            }
        }
    }
}
