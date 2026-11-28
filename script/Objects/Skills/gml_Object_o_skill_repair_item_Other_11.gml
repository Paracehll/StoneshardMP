if (interact_id == -4)
    interact_id = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 8074);

if (interact_id > 0)
{
    if (interact_id.image_alpha == 1)
    {
        var isok = false;
        var _repair_value = repair_value;
        var _all_type = true;
        
        if (object_is_ancestor(parent.object_index, o_inv_fragment))
        {
            scr_characterStatsUpdateAdd("usedFragments", 1);
            var _lvl = interact_id.LVL;
            
            switch (parent.object_index)
            {
                case o_inv_fragment_cloth01:
                    _repair_value = 2;
                    break;
                
                case o_inv_fragment_cloth02:
                    _repair_value = 4;
                    break;
                
                case o_inv_fragment_cloth03:
                    _repair_value = 6;
                    break;
                
                case o_inv_fragment_cloth04:
                    _repair_value = 8;
                    break;
                
                case o_inv_fragment_leather01:
                    _repair_value = 3;
                    break;
                
                case o_inv_fragment_leather02:
                    _repair_value = 6;
                    break;
                
                case o_inv_fragment_leather03:
                    _repair_value = 9;
                    break;
                
                case o_inv_fragment_leather04:
                    _repair_value = 12;
                    break;
                
                case o_inv_fragment_metal01:
                    _repair_value = 5;
                    break;
                
                case o_inv_fragment_metal02:
                    _repair_value = 10;
                    break;
                
                case o_inv_fragment_metal03:
                    _repair_value = 15;
                    break;
                
                case o_inv_fragment_metal04:
                    _repair_value = 20;
                    break;
            }
        }
        else if (parent.object_index == o_inv_repkit)
        {
            with (interact_id)
            {
                var _duration = scr_inv_atr("Duration");
                var _max_duration = scr_inv_atr("MaxDuration");
                var _duration_coef = power(min(_duration / (0.9 * _max_duration), 1), 4);
                _repair_value = max(15 * _duration_coef, 1);
                
                if (scr_passive_skill_is_open(473, 5376))
                    _repair_value *= 1.33;
            }
        }
        
        with (interact_id)
        {
            scr_inv_atr_set("Duration", scr_inv_atr("Duration") + math_round(_repair_value), true);
            var _duration = scr_inv_atr("Duration");
            var _max_duration = scr_inv_atr("MaxDuration");
            
            if (_duration > _max_duration)
            {
                scr_inv_atr_set("Duration", scr_inv_atr("MaxDuration"), true);
                _duration = _max_duration;
            }
            
            if (_duration == _max_duration)
            {
                if (object_index == o_inv_torch)
                {
                    if (!(ds_map_find_value(data, "is_fire") == true))
                    {
                        ds_map_set(data, "is_execute", false);
                        i_index = 3;
                    }
                }
                
                DurDecrease = 1;
                __dsDebuggerMapClear(crash_value_map);
            }
            
            var _sound = -4;
            
            switch (ds_map_find_value_ext(data, "Material", "N/A"))
            {
                case "cloth":
                    _sound = 681;
                    break;
                
                case "wood":
                    _sound = 697;
                    break;
                
                default:
                    _sound = 487;
                    break;
            }
            
            audio_play_sound(_sound, 4, 0);
            sh_diss = 200;
            
            if (inmouse)
            {
                scr_guiInteractiveEventPerform(id, 1);
                scr_guiInteractiveEventPerform(id, 0);
            }
        }
        
        with (parent)
        {
            sh_diss = 200;
            
            if (object_is_ancestor(object_index, o_inv_consum_active))
                scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_actionsLogGetName(id)]);
        }
        
        with (o_player)
            scr_atr_calc(id);
        
        event_user(0);
    }
}

interact_id = -4;
