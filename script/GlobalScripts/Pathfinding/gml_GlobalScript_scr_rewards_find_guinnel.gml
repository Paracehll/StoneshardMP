function scr_rewards_find_guinnel_1()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_1"))
    {
        if (global.__smh_scr_rewards_find_guinnel_1)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_1", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    print("Cutscene script 1");
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_MeetVerren", 1);
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToGuinnelHouse", 0);
    
    with (o_verren_brynn)
        target_array = [154169, 154169, 154169, 154169];
    
    scr_allturn();
}

function scr_rewards_find_guinnel_2()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_2"))
    {
        if (global.__smh_scr_rewards_find_guinnel_2)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_2", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    print("Cutscene script 2");
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToGuinnelHouse", 1);
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_EnterGuinnelHouse", 0);
    
    with (o_verren_brynn)
    {
        var _x = x;
        var _y = y;
        scr_invis_enable_npc(true, true);
        scr_collision_add_enemy(o_controller.newgrid, _x div 26, _y div 26);
    }
}

function scr_rewards_find_guinnel_3()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_3"))
    {
        if (global.__smh_scr_rewards_find_guinnel_3)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_3", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    print("Cutscene script 3");
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_EnterGuinnelHouse", 1);
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_FindClues", 0);
    scr_dialogue_complete("verren_guinnelHouse06", 1);
}

function scr_rewards_find_guinnel_4()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_4"))
    {
        if (global.__smh_scr_rewards_find_guinnel_4)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_4", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    print("Cutscene script 4");
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_FindClues", 1);
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_SearchCabinet", 0);
    
    with (o_verren_brynn)
        target_array = [207025, 207025, 207025, 207025];
}

function scr_rewards_find_guinnel_5()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_5"))
    {
        if (global.__smh_scr_rewards_find_guinnel_5)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_5", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    print("Cutscene script 5");
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_SearchCabinet", 1);
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_LabDescend", 0);
    
    with (o_cutscene_controller)
        event_user(0);
    
    with (instance_create_depth(x, y, 0, o_npc_walk_controller))
    {
        owner = 7072;
        target = 207026;
        completion_callback = scr_verren_guinnel_transition;
    }
}

function scr_rewards_find_guinnel_6()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_6"))
    {
        if (global.__smh_scr_rewards_find_guinnel_6)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_6", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    print("Cutscene script 6");
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_LabDescend", 1);
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_SearchLab", 0);
}

function scr_rewards_find_guinnel_door_1()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_door_1"))
    {
        if (global.__smh_scr_rewards_find_guinnel_door_1)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_door_1", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    with (o_cutscene_controller)
        event_user(0);
    
    with (o_verren_brynn)
    {
        scr_npc_change_animation(17173);
        scr_audio_play_at(2508);
    }
}

function scr_rewards_find_guinnel_door_2()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_door_2"))
    {
        if (global.__smh_scr_rewards_find_guinnel_door_2)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_door_2", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    with (o_cutscene_controller)
        event_user(0);
    
    with (o_verren_brynn)
    {
        scr_npc_change_animation(2743);
        scr_audio_play_at(2487);
    }
}

function scr_rewards_find_guinnel_door_3()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_door_3"))
    {
        if (global.__smh_scr_rewards_find_guinnel_door_3)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_door_3", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    with (o_cutscene_controller)
        event_user(0);
    
    with (o_verren_brynn)
    {
        scr_npc_change_animation(14972);
        scr_audio_play_at(2482);
    }
    
    with (o_GuinnelDoor)
        event_user(0);
}

function scr_rewards_find_guinnel_7()
{
    if (variable_global_exists("__smh_scr_rewards_find_guinnel_7"))
    {
        if (global.__smh_scr_rewards_find_guinnel_7)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_rewards_find_guinnel_7", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    print("Cutscene script 7");
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_SearchLab", 1);
    scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToCamp", 0);
    scr_caravanPositionSet(28, 32);
    
    with (207141)
        is_quest = false;
    
    with (o_cutscene_controller)
        event_user(0);
    
    with (instance_create_depth(x, y, 0, o_npc_walk_controller))
    {
        owner = 7072;
        target = 207130;
        completion_callback = scr_verren_guinnel_leave;
    }
}

function scr_rewards_lab_search()
{
    var _questValue = scr_globaltile_get("guinnelQuestValue");
    scr_globaltile_set("guinnelQuestValue", _questValue + 1);
    
    if (_questValue >= -1)
    {
        scr_cutsceneStart(15, scr_GuinnelHouseSearchFirstFloor);
        
        with (207027)
            image_xscale = 1;
    }
}

function scr_rewards_lab2_search()
{
    var _questValue = scr_globaltile_get("guinnelQuestValue");
    scr_globaltile_set("guinnelQuestValue", _questValue + 1);
    scr_rewards_lab2_search_check_completion();
}

function scr_rewards_lab2_search_check_completion()
{
    if (room != r_GuinnelLab || scr_dialogue_complete("guinnelLab000"))
        return false;
    
    if (scr_globaltile_get("guinnelQuestValue") >= 5)
    {
        with (o_verren_brynn)
            dialog_id = "gwynell_answers_notes_found";
        
        scr_cutsceneStart(65, scr_GuinnelHouseSearchSecondFloor);
        return true;
    }
    
    return false;
}

function scr_verren_guinnel_leave()
{
    with (o_verren_brynn)
    {
        scr_invis_enable_npc();
        instance_destroy(id, 0);
    }
    
    with (o_cutscene_controller)
        event_user(1);
}

function scr_verren_guinnel_transition()
{
    with (o_verren_brynn)
    {
        scr_invis_enable_npc();
        instance_destroy(id, 0);
    }
    
    with (o_cutscene_controller)
        event_user(1);
}

function scr_verren_guinnel_complete()
{
    if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToCamp") < 1)
    {
        scr_quest_set_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToCamp", 1);
        scr_quest_set_complete("questGuinnelAnswers");
        scr_container_add_new_item(6445, 150, -4, global.caravanStashDataList1, true);
    }
}

function scr_verren_guinnel_complete_create_hint()
{
    scr_hintCreate(50, global.cameraHeight / 2, "plot", 1, -4, 0, 0, 1);
}
