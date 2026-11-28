function scr_dialogue_start(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_dialogue_start"))
    {
        if (global.__smh_scr_dialogue_start)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_dialogue_start", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg0 == undefined)
        arg0 = -1;
    
    if (arg1 == undefined)
        arg1 = undefined;
    
    try
    {
        var _is_real_npc = false;
        
        if (instance_is(self, 4563) || instance_is(self, 4575))
        {
            var _owner_variables = variable_struct_get(self, "dialog_variables");
            
            if (__is_undefined(arg1))
            {
                if (is_struct(_owner_variables))
                    arg1 = _owner_variables;
                else
                    arg1 = {};
            }
            
            variable_struct_set(arg1, "owner", variable_struct_get(arg1, "owner") ?? id);
            _is_real_npc = true;
            
            if (arg0 == -1)
                arg0 = dialog_id;
        }
        
        if (_is_real_npc)
        {
            if (arg0 == "gwynell_answers_verren_found" && !scr_dialogue_verren_guinnel_is_at_house())
            {
                if (scr_dialogue_complete("guinnelHouse00"))
                {
                    scr_random_speech("interruptVerren", 100, id, true);
                    return -4;
                }
            }
            else if (instance_is(self, 1529) && scr_npc_enchanter_recipeManticore_on_street_check_walking())
            {
                scr_random_speech("lowcreyInterrupt", 100, id, true);
                return -4;
            }
        }
        
        if (!is_struct(arg1))
            arg1 = {};
        
        if (instance_exists(o_dialogue) || (_is_real_npc && scr_instance_exists_in_list(5928)))
            return -4;
        
        with (o_skill)
        {
            if (is_activate)
                event_user(15);
        }
        
        with (o_Attitude)
        {
            if (is_activate)
                event_user(0);
        }
        
        with (o_aoe_range)
            instance_destroy();
        
        with (o_container_parent)
            event_user(15);
        
        var _dialog_context = undefined;
        
        if (!is_string(arg0))
        {
            print_e("scr_dialogue_start(\"" + string(arg0) + "\") failed: argument0 is expected to be a string, but got " + string(typeof(arg0)));
            return -4;
        }
        
        if (scr_caravanEventDataGet("id") == arg0)
        {
            var _payload = ds_map_find_value(global.caravan_event_active, "payload");
            
            if (_payload && !ds_map_empty(_payload))
            {
                scr_struct_merge_from_dsmap(arg1, _payload);
                print("Updated dialogue variables from payload:\n    " + string(arg1));
            }
            else
            {
                print("No caravan event payload present");
            }
        }
        
        _dialog_context = gml_Script_scr_bounty_revamp_dialogue_context_create(arg0, arg1);
        
        if (!is_struct(_dialog_context))
        {
            print_e("scr_dialogue_start(\"" + string(arg0) + "\") failed: \"" + (is_string(arg0) ? arg0 : ("[" + typeof(arg0) + "]")) + "\" (failed to load or not found)");
            return -4;
        }
        
        var _monologue = _dialog_context.Monologue;
        
        with (scr_dialog_create(id, _monologue))
        {
            dialog_id = _dialog_context;
            interact_id = -4;
            
            if (_is_real_npc)
            {
                scr_camera_set_target(other.id);
                interact_id = other.id;
            }
            
            topic = _dialog_context.RootFragment;
            
            if (!__is_undefined(variable_struct_get(arg1, "topic")))
                topic = variable_struct_get(arg1, "topic");
            
            if (variable_struct_exists(arg1, "is_activate"))
            {
                is_activate = variable_struct_get(arg1, "is_activate");
                variable_struct_remove(arg1, "is_activate");
            }
            
            debug_print("(" + string(id) + ")", "Dialogue created");
            debug_print("  Topic:", "\"" + topic + "\"");
            debug_print("  Variables:", arg1);
            debug_print("  NPC dialogue:", _is_real_npc ? "true" : "false");
            
            if (scr_dialogue_is_first_talk(arg0))
            {
                if (!string_starts_with(arg0, "verren_comm"))
                    scr_dialogue_check_uncomplete_all(arg0);
            }
            
            scr_dialogue_advance(topic);
            
            if (dialogue_ended)
            {
                debug_print("(" + string(id) + ")", "Dialogue_Start abrupted forcefully.");
                
                with (o_dialogue)
                {
                    if (id != other.id)
                        return id;
                }
                
                return -4;
            }
            
            if (_is_real_npc)
            {
                with (owner)
                {
                    if (instance_exists(o_player))
                        scr_actionsLog("npcTalk", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
                    
                    if (is_sleeping)
                    {
                        event_user(7);
                        state = "idle";
                        scr_update_FSM_NPC();
                        state = "move_to_work";
                        state_kd = 2;
                    }
                    
                    if (idle_state || state == "move_to_player")
                        scr_setside(5376);
                    
                    with (o_player)
                        scr_setside(other.id);
                }
            }
            
            audio_play_sound(snd_dialog_window_open_st, 0, false);
            return id;
        }
    }
    catch (e)
    {
        show_error_message("DIALOGUE SYSTEM CRASH", "scr_dialogue_start\n" + e.longMessage);
        debug_print(e.longMessage);
        debug_print("!!!", "scr_dialogue_start failed!");
    }
    
    return -4;
}

function scr_dialogue_start_topic(arg0, arg1, arg2 = {})
{
    arg2.topic = arg1;
    return scr_dialogue_start(arg0, arg2);
}
