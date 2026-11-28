function scr_dialogue_proximity_activation_check_turn()
{
    if (instance_exists(o_dialogue) || scr_is_cutscene() || instance_exists(o_trade_inventory))
        exit;
    
    var __check_npc_try_start_dialogue = function(arg0, arg1, arg2 = 6, arg3 = true)
    {
        if (!instance_exists(arg0) || instance_exists(o_dialogue))
            return false;
        
        var _nearest = -4;
        
        with (arg0)
        {
            if (!is_visible() || state == "KO" || state == "transition")
                continue;
            
            if (object_is_ancestor(object_index, o_npc_guard_brynn) && arg1 == "brynn_guard_amity")
            {
                if (arg3 && !scr_enemy_vision_check(5376))
                    continue;
                
                if (id_name == "brynn_guard_common_1" || id_name == "brynn_guard_common_2" || id_name == "brynn_guard_common_6" || id_name == "brynn_guard_common_7" || id_name == "brynn_guard_common_NE_2" || id_name == "brynn_guard_common_NE_3" || object_index == o_npc_guard_brynn_arbalester)
                    continue;
            }
            
            if (alarm[5] <= 0)
            {
                var _distance = scr_tile_distance(id, 5376);
                
                if (_distance < arg2)
                {
                    arg2 = _distance;
                    _nearest = id;
                }
            }
        }
        
        if (instance_exists(_nearest))
        {
            with (_nearest)
            {
                scr_dialogue_start(arg1);
                return true;
            }
        }
        
        return false;
    };
    
    if (instance_exists(o_npc_darrel_caravan))
    {
        if (scr_caravanFollowerEventDarrelFodderCheckComplete())
            __check_npc_try_start_dialogue(1116, "darrel_opp_fodder_reward");
    }
    
    if (instance_exists(o_npc_leif_caravan))
    {
        if (scr_caravanFollowerEventLeifGambleCheckComplete())
            __check_npc_try_start_dialogue(4764, "leif_gamble_result");
    }
    
    if (instance_exists(o_npc_alda_caravan))
    {
        if (scr_caravanFollowerEventAldaHuntCheckComplete())
        {
            __check_npc_try_start_dialogue(1339, "alda_opp_hunt_complete");
        }
        else if (scr_caravanFollowerPerksGetValue("Reconnaisance", "is_activated"))
        {
            if (scr_caravanFollowerPerksGetValue("Reconnaisance", "exploring_time") <= 0 && __check_npc_try_start_dialogue(1339, "alda_caravan_scouting_complete"))
                scr_caravanFollowerPerksSetValue("Reconnaisance", "is_activated", false);
        }
        else if (scr_caravanEventExists("alda_troll"))
        {
            __check_npc_try_start_dialogue(1339, "alda_troll");
        }
        else if (scr_caravanEventExists("alda_den"))
        {
            __check_npc_try_start_dialogue(1339, "alda_den");
        }
        else if (scr_caravanEventExists("alda_manticore"))
        {
            __check_npc_try_start_dialogue(1339, "alda_manticore");
        }
    }
    
    if (instance_exists(o_npc_guard_brynn) && !scr_dialogue_complete("brynnAmityGuard00") && scr_dialogue_complete("arrivalBrynn01"))
    {
        if (room != r_BrynnJail && scr_dialogue_check_reputation("Brynn", "benevolence"))
        {
            if (__check_npc_try_start_dialogue(5113, "brynn_guard_amity"))
                exit;
        }
    }
    
    if (instance_exists(o_verren_brynn))
    {
        if (room == r_GuinnelLab && scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_SearchLab") == 0)
        {
            scr_rewards_lab2_search_check_completion();
        }
        else
        {
            with (o_verren_brynn)
            {
                if (is_string(caravan_comm_dialog_id))
                {
                    if (__check_npc_try_start_dialogue(id, caravan_comm_dialog_id))
                        exit;
                }
            }
        }
    }
    
    if (0 || global.playerGridX == -4)
    {
        with (o_vampire_guard)
        {
            if (visible && is_visible(id) && !isHadDialog && __check_npc_try_start_dialogue(id, "prologue_verren_5", 99))
            {
                scr_quest_set_progress("Escape the Dungeon", "Find the Exit", 1);
                scr_quest_set_progress("Escape the Dungeon", "Kill the Guard", 0);
                ai_is_on = true;
                
                with (o_vampire_guard)
                    isHadDialog = true;
                
                scr_camera_set_target(id);
                scr_agred(100);
                scr_stop_player();
            }
        }
    }
    
    if (room == r_tavernWillow1floor)
    {
        if (instance_exists(o_npc_wigmar) && !instance_exists(o_npc_dialogue_trigger_vigmar_admiration) && !scr_dialogue_complete("admirationVigmar00"))
        {
            with (o_npc_wigmar)
            {
                var _reputation = scr_globaltile_get("reputation");
                
                if (state == "work" && _reputation >= 4000 && (sprite_index == s_npc_wigmar_bartenderidle_01 || sprite_index == s_npc_wigmar_bartenderidle_02))
                    __check_npc_try_start_dialogue(id, "willow_vigmar_admiration", 4);
            }
        }
        
        if (instance_exists(o_npc_lowcrey) && room == r_tavernWillow1floor && __is_undefined(scr_quest_get_active_by_group("WillowLowcrey")) && scr_dialogue_complete("lowcreyGreeting"))
        {
            with (o_npc_lowcrey)
            {
                if (state == "transition" || !can_start_quest_dialogue)
                    continue;
                
                var _result = false;
                
                if (scr_dialogue_complete("__blacktablet_reliclost_flag") && !scr_dialogue_complete("blackTabletLostLowcrey01a") && !scr_dialogue_complete("blackTabletFinalLowcrey01a_pc") && !scr_dialogue_complete("blackTabletFailedLowcrey01"))
                    _result = __check_npc_try_start_dialogue(id, "crossroad_chapel_lowcrey_final", 3);
                else if (!scr_dialogue_complete("briefManticore00") && scr_globaltile_reputation_perk_exists("specialQuest") && scr_quest_get_complete("BlackTablet"))
                    _result = __check_npc_try_start_dialogue(id, "willow_lowcrey", 3, false);
                else if (!scr_dialogue_complete("blackTabletIntroLowcrey00") && scr_globaltile_reputation_get() >= 3000 && !scr_quest_get_complete("BlackTablet"))
                    _result = __check_npc_try_start_dialogue(id, "crossroad_chapel_lowcrey", 3, false);
                else
                    _result = true;
                
                if (_result)
                    can_start_quest_dialogue = false;
            }
        }
    }
    
    if (instance_exists(o_npc_ragpicker) && !scr_dialogue_complete("fleaMarketIntro00"))
    {
        if (__check_npc_try_start_dialogue(5414, "flea_market", 4))
            exit;
        
        if (__check_npc_try_start_dialogue(2003, "flea_market", 4))
            exit;
    }
}
