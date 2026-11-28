function scr_everyPlayerTurnQuestTriggers()
{
    if (variable_global_exists("__smh_scr_everyPlayerTurnQuestTriggers"))
    {
        if (global.__smh_scr_everyPlayerTurnQuestTriggers)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_everyPlayerTurnQuestTriggers", global.__sma);
            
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
    
    if (scr_quest_get_active("LostPlane"))
    {
        if (__player_has_item(3212))
        {
            if (scr_quest_get_progress("LostPlane", "PlaneFind") == 0)
            {
                scr_quest_set_progress("LostPlane", "PlaneFind", 1);
                scr_quest_set_progress("LostPlane", "PlaneReturn", 0);
            }
        }
        else if (scr_quest_get_progress("LostPlane", "PlaneFind") == 1 || scr_quest_get_progress("LostPlane", "PlaneReturn") == 0)
        {
            scr_quest_set_progress("LostPlane", "PlaneFind", 0);
            scr_quest_set_progress("LostPlane", "PlaneReturn", -1);
        }
    }
    
    if (scr_quest_get_active("AbbeyContract"))
    {
        if (scr_quest_get_progress("AbbeyContract", "AbbeyContract_EarnMoney") == 0)
        {
            if (gold >= 1000)
            {
                scr_quest_set_progress("AbbeyContract", "AbbeyContract_EarnMoney", 1);
                scr_quest_set_progress("AbbeyContract", "AbbeyContract_EarnMoneyReturn", 0);
            }
        }
        else if (scr_quest_get_progress("AbbeyContract", "AbbeyContract_EarnMoney") == 1)
        {
            if (gold < 1000)
            {
                scr_quest_set_progress("AbbeyContract", "AbbeyContract_EarnMoney", 0);
                scr_quest_set_progress("AbbeyContract", "AbbeyContract_EarnMoneyReturn", -1);
            }
        }
    }
    
    if (scr_quest_get_active("VineryThief"))
    {
        if (scr_quest_get_progress("VineryThief", "VineryThief_ReturnWine") == 0)
        {
            if (scr_npc_lines_vineyard_thief_check_wine())
            {
                if (scr_quest_get_timestamp("VineryThief") == -4)
                    scr_quest_set_timestamp("VineryThief", scr_timeGetTimestamp());
                
                scr_quest_set_progress("VineryThief", "VineryThief_ReturnWine", 1);
                scr_quest_set_progress("VineryThief", "VineryThief_Reward", 0);
                var _camp = scr_glmap_getLocation("VineyardThiefCamp");
                var _camp_x = _camp.x;
                var _camp_y = _camp.y;
                scr_globaltile_set("isClear", true, _camp_x, _camp_y);
            }
        }
        else if (scr_quest_get_progress("VineryThief", "VineryThief_ReturnWine") == 1)
        {
            if (!scr_npc_lines_vineyard_thief_check_wine())
            {
                scr_quest_set_progress("VineryThief", "VineryThief_ReturnWine", 0);
                scr_quest_set_progress("VineryThief", "VineryThief_Reward", -1);
            }
        }
        
        with (o_inv_comm_wine)
        {
            if (is_numeric(data) && ds_map_find_value(data, "vineryThiefIndicator") && item_retrieval_quest == -4)
                scr_questItemRetrievalInit("VineryThief", "VineryThief_ReturnWine");
        }
    }
    
    if (scr_quest_get_active("BlackTablet"))
    {
        var _has_relic = __player_has_item(556, true);
        
        with (o_BlackTablet_ritual_turn_counter)
            event_user(0);
        
        if (_has_relic)
        {
            if (scr_dialogue_complete("__blacktablet_reliclost_flag"))
                scr_dialogue_complete("__blacktablet_reliclost_flag", false);
            
            if (scr_npc_lines_black_tablet_is_ritual_complete() || scr_npc_lines_black_tablet_is_ritual_failed() || scr_dialogue_complete("__blacktablet_priestrelicfailed_flag"))
            {
                if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnRelicPriest") == 0 || scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnRelicLowcrey") == 0 || scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal") == 0)
                    scr_quest_set_timestamp("BlackTablet", scr_timeGetTimestamp());
            }
        }
        
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_FindRelic") == 0 || scr_quest_get_progress("BlackTablet", "BlackTablet_ReachCrypt") == 0)
        {
            if (!__player_has_item(1902, true))
            {
                if (scr_quest_get_timestamp("BlackTablet") <= 0)
                {
                    scr_dialogue_complete("__blacktablet_keylost_flag", true);
                    scr_quest_set_timestamp("BlackTablet", scr_timeGetTimestamp());
                    print_i("Keylost flag was set");
                }
            }
            else if (scr_quest_get_timestamp("BlackTablet") > 0)
            {
                scr_dialogue_complete("__blacktablet_keylost_flag", false);
                scr_quest_set_timestamp("BlackTablet", -4);
                print_i("Keylost flag was unset");
            }
        }
        else if (scr_dialogue_complete("__blacktablet_keylost_flag"))
        {
            scr_dialogue_complete("__blacktablet_keylost_flag", false);
            print_i("Keylost flag was unset");
        }
        
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReadNote") == 0)
        {
            if (__player_has_item(5781, true) || __player_has_item(179, true))
                scr_quest_set_timestamp("BlackTablet", scr_timeGetTimestamp());
            
            if (scr_dialogue_complete("__blacktablet_bookread_flag") && __player_has_item(1902, true))
            {
                scr_quest_set_progress("BlackTablet", "BlackTablet_ReadNote", 1);
                scr_quest_set_progress("BlackTablet", "BlackTablet_ReachCrypt", 0);
                scr_quest_set_timestamp("BlackTablet", 0);
            }
        }
        
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_PickTablet") >= 0)
        {
            if (scr_quest_get_progress("BlackTablet", "BlackTablet_PickTablet") == 0)
            {
                if (_has_relic)
                {
                    scr_quest_set_progress("BlackTablet", "BlackTablet_PickTablet", 1);
                    scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", 0);
                }
            }
            else if (scr_quest_get_progress("BlackTablet", "BlackTablet_PickTablet") == 1)
            {
                if (!_has_relic)
                {
                    scr_quest_set_progress("BlackTablet", "BlackTablet_PickTablet", 0);
                    scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", -1);
                }
            }
        }
        else if (!scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnRelicLowcrey") && !scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnRelicPriest"))
        {
            if (scr_quest_get_progress("BlackTablet", "BlackTablet_FindRelic") == 0)
            {
                if (_has_relic)
                {
                    scr_quest_set_progress("BlackTablet", "BlackTablet_FindRelic", 1);
                    
                    if (scr_npc_lines_black_tablet_is_ritual_failed() || scr_npc_lines_black_tablet_is_ritual_complete())
                        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", 0);
                    else
                        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicLowcrey", 0);
                    
                    if (!scr_dialogue_complete("__blacktablet_priestdead_flag"))
                        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicPriest", 0);
                    
                    var _ts = scr_quest_get_timestamp("BlackTablet");
                    
                    if (_ts <= 0)
                    {
                        print_i("Timestamp activation");
                        scr_quest_set_timestamp("BlackTablet", scr_timeGetTimestamp());
                    }
                }
            }
            else if (scr_quest_get_progress("BlackTablet", "BlackTablet_FindRelic") == 1)
            {
                if (!_has_relic)
                {
                    scr_quest_set_progress("BlackTablet", "BlackTablet_FindRelic", 0);
                    scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicLowcrey", -1);
                    scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicPriest", -1);
                    scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", -1);
                }
            }
        }
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
