function scr_everyHourQuestTriggers()
{
    if (variable_global_exists("__smh_scr_everyHourQuestTriggers"))
    {
        if (global.__smh_scr_everyHourQuestTriggers)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_everyHourQuestTriggers", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var __player_has_item = function(arg0, arg1 = false)
    {
        if (arg1 && scr_dialogue_check_item_caravan_stash(arg0))
            return true;
        
        return scr_instance_exists_item(arg0, "count", false, UnknownEnum.Value_8, "quality") != 0;
    };
    
    if (scr_quest_get_active("questManticore"))
    {
        if (scr_quest_get_progress("questManticore", "questManticore_ElixirWait") == 0)
        {
            if (scr_timeGetPassed(scr_quest_get_timestamp("questManticore"), 2) >= 5)
            {
                scr_quest_set_progress("questManticore", "questManticore_ElixirWait", 1);
                scr_quest_set_progress("questManticore", "questManticore_TakeElixir", 0);
            }
        }
        else if (scr_quest_get_progress("questManticore", "questManticore_BringCradle02") == 0 && scr_quest_get_progress("questManticore", "questManticore_BringCradle") == -2)
        {
            if (scr_timeGetPassed(scr_quest_get_timestamp("questManticore"), 2) >= 48)
            {
                scr_npc_enchanter_rewardManticore_3(true);
                scr_quest_set_progress("questManticore", "questManticore_BringCradle02", -2);
                scr_quest_set_failed("questManticore");
                
                if (room == r_tavernWillow1floor)
                {
                    with (o_npc_dialogue_trigger)
                    {
                        if (owner == 1529 || instance_is(owner, 1529))
                            dialog_id = "lowcrey_no_cradle";
                    }
                }
            }
        }
    }
    
    if (scr_quest_get_active("VineryThief"))
    {
        if (!scr_quest_get_progress("VineryThief", "VineryThief_Reward"))
        {
            var _ts = scr_quest_get_timestamp("VineryThief");
            
            if (_ts > 0 && scr_timeGetPassed(_ts, 2) >= 72)
            {
                scr_quest_discard("VineryThief", true);
                scr_npc_lines_vineyard_quest_failed();
            }
        }
    }
    
    if (scr_quest_get_active("BlackTablet"))
    {
        with (o_player)
            scr_everyPlayerTurnQuestTriggers();
        
        var _ts = scr_quest_get_timestamp("BlackTablet");
        
        if (_ts > 0 && scr_timeGetPassed(_ts, 2) >= 24)
        {
            if (scr_globaltile_get("Location") == "RoadsideCemetery" || scr_globaltile_get("Location") == "RottenWillow")
            {
                scr_quest_set_timestamp("BlackTablet", _ts + 120);
            }
            else if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReadNote") == 0 && !(__player_has_item(5781, true) || __player_has_item(179, true)))
            {
                scr_npc_lines_black_tablet_ritual_failure();
                scr_dialogue_complete("__blacktablet_reliclost_flag", true);
                scr_quest_discard("BlackTablet", true);
            }
            else if ((scr_dialogue_complete("__blacktablet_keylost_flag") || scr_dialogue_complete("__blacktablet_relicobtained_flag")) && !scr_dialogue_complete("__blacktablet_reliclost_flag") && !__player_has_item(556, true) && !__player_has_item(1902, true))
            {
                if (scr_dialogue_complete("__blacktablet_relicobtained_flag"))
                {
                    print_i("aeon_tabula is now considered lost");
                    
                    if (!scr_npc_lines_black_tablet_is_ritual_complete())
                    {
                        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_ReturnRelicPriest", true);
                        scr_npc_lines_black_tablet_ritual_failure();
                    }
                }
                else
                {
                    print_i("key_questRC02 is now considered lost");
                }
                
                scr_dialogue_complete("__blacktablet_reliclost_flag", true);
                scr_quest_set_timestamp("BlackTablet", scr_timeGetTimestamp());
            }
            else if (scr_dialogue_complete("__blacktablet_priestrelicfailed_flag") || scr_npc_lines_black_tablet_is_ritual_complete() || scr_npc_lines_black_tablet_is_ritual_failed())
            {
                scr_npc_lines_black_tablet_update_preset();
                scr_npc_lines_black_tablet_dungeon_close();
                scr_quest_discard("BlackTablet", true);
                scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_ReturnRelicLowcrey", true);
                scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_FindRelic", true);
                
                if (!scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal"))
                    scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", -2);
            }
            else
            {
                scr_quest_set_timestamp("BlackTablet", scr_timeGetTimestamp());
                scr_dialogue_complete("__blacktablet_priestrelicfailed_flag", true);
            }
        }
    }
    
    if (scr_quest_get_started("BlackTablet") && is_numeric(ds_map_find_value(global.characterDataMap, "questBlackTabletOutcomeTimestamp")))
    {
        var _ts = ds_map_find_value(global.characterDataMap, "questBlackTabletOutcomeTimestamp");
        var _duration = scr_npc_lines_black_tablet_is_ritual_failed() ? 2 : 24;
        
        if (_ts > 0 && scr_timeGetPassed(_ts, 2) >= _duration)
        {
            if (scr_globaltile_get("Location") == "RoadsideCemetery" || scr_quest_get_progress("BlackTablet", "BlackTablet_CheckGrimms") == 0 || scr_quest_get_progress("BlackTablet", "BlackTablet_ReadNote") == 0)
            {
                var _timestamp_delayed = _ts + 60;
                ds_map_replace(global.characterDataMap, "questBlackTabletOutcomeTimestamp", _timestamp_delayed);
                scr_globaltile_timestamp_set("quest_corpse_cleanup", scr_timeGetTimestamp());
            }
            else if (scr_npc_lines_black_tablet_check_tabula_pickup_preset_change_blocker())
            {
                var _timestamp_delayed = _ts + 60;
                ds_map_replace(global.characterDataMap, "questBlackTabletOutcomeTimestamp", _timestamp_delayed);
                print_i("Unable to replace r_RoadsideCemeteryMid preset - player hasn't picked up the tabula yet");
            }
            else
            {
                scr_npc_lines_black_tablet_update_preset(true);
                
                if (scr_dialogue_complete("__blacktablet_priestrelicfailed_flag") && !scr_npc_lines_black_tablet_is_ritual_complete())
                    scr_npc_lines_black_tablet_ritual_failure(true, true);
                
                if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReachCrypt") == -1)
                    scr_npc_lines_black_tablet_start_timer();
            }
        }
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
