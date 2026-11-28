function scr_npc_lines_verren_caravan_gathering_followers_get_darrel_locations()
{
    var _pool = ["r_tavern_SentinelInn1floor", "r_DocksTavern01floor", "r_tavern_GoldenSpikeInn1floor"];
    return _pool;
}

function scr_npc_lines_verren_caravan_hiring_choose_darrel_location()
{
    if (variable_global_exists("__smh_scr_npc_lines_verren_caravan_hiring_choose_darrel_location"))
    {
        if (global.__smh_scr_npc_lines_verren_caravan_hiring_choose_darrel_location)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_npc_lines_verren_caravan_hiring_choose_darrel_location", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _pool = scr_npc_lines_verren_caravan_gathering_followers_get_darrel_locations();
    var _location = _pool[irandom(array_length(_pool) - 1)];
    ds_map_replace(global.characterDataMap, "darrel_location", _location);
}

function scr_npc_lines_verren_caravan_hiring_darrel_is_inn_state()
{
    if (scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_InnSentinell") == 0 || scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_InnDocks") == 0 || scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_InnGoldenGrain") == 0)
        return true;
    
    return false;
}

function scr_npc_lines_verren_caravan_hiring_darrel_location_check()
{
    if (scr_caravanFollowerExists(object_get_name(o_npc_darrel_caravan)))
    {
        if (!scr_npc_get_global_info("packing_up"))
            instance_destroy_enemy_not_execute();
        else
            target_array = target_array_switch;
        
        exit;
    }
    
    var _location = ds_map_find_value(global.characterDataMap, "darrel_location");
    var _correct_location = false;
    
    if (!__is_undefined(_location))
    {
        if (room_get_name(room) == _location)
            _correct_location = true;
    }
    
    debug_print("    Quest state Inn", scr_npc_lines_verren_caravan_hiring_darrel_is_inn_state());
    debug_print("    Location", _location, _correct_location);
    
    if (scr_npc_lines_verren_caravan_hiring_darrel_is_inn_state() && !_correct_location)
    {
        instance_destroy_enemy_not_execute();
        exit;
    }
    
    if (scr_quest_get_started("GatheringFollowersMaster"))
    {
        var _spoken = scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_SpeakWithDarrel") == 0;
        var _closer_camp = scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_CloserCamp") == 0;
        var _free_space = scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_FreeSpace") == 0;
        debug_print("    SpeakWithDarrel:", _spoken);
        debug_print("    CloserCamp:", _closer_camp);
        debug_print("    FreeSpace:", _free_space);
        
        if ((_spoken && !(_closer_camp || _free_space)) || !_correct_location)
            instance_destroy_enemy_not_execute();
    }
    else
    {
        instance_destroy_enemy_not_execute();
    }
}

function scr_npc_lines_verren_check_follower_quest_available(arg0)
{
    var _quest_list = [];
    var _index = scr_array_get_index(_quest_list, arg0);
    
    if (_index == -1)
        show_error("Unknown follower quest id \"" + string(arg0) + "\"", true);
    else
        array_delete(_quest_list, _index, 1);
    
    if (scr_quest_get_complete(arg0))
        return false;
    
    var _count = array_length(_quest_list);
    var i = _count - 1;
    
    while (i >= 0)
    {
        if (scr_quest_get_active(_quest_list[i]))
            return false;
        
        i--;
    }
    
    return true;
}

function scr_npc_lines_verren_caravan_hint_supporterCaravan()
{
    if (scr_user_installed_dlc(UnknownEnum.Value_3))
        scr_hintCreate(50, global.cameraHeight / 2, "supporterCaravan", 1, -4, 0, 0, 1);
}

function scr_npc_lines_verren_caravan_create_leif_camp()
{
    var _globalX = 21;
    var _globalY = 29;
    scr_globaltile_reset(_globalX, _globalY, 659);
    scr_globaltile_location_replace("PointOfInterest", "Location", "QuestPlaces", "LeifCamp", _globalX, _globalY);
}

function scr_npc_lines_verren_caravan_hiring_leif_start_fight()
{
    if (scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_WinTheFight"))
        exit;
    
    if (!scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_VisitLeifCamp"))
        scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_VisitLeifCamp", 1);
    
    if (scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_SortOutConflict") == 0)
        scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_SortOutConflict", -2);
    
    with (o_npc_leif_merc01)
    {
        scr_npc_transition_to_enemy(false);
        scr_stateAttackAbs(true);
        
        with (o_unit_text)
        {
            if (owner == other.id)
                instance_destroy();
        }
    }
    
    with (o_npc_leif_merc02)
    {
        scr_npc_transition_to_enemy(false);
        scr_stateAttackAbs(true);
        
        with (o_unit_text)
        {
            if (owner == other.id)
                instance_destroy();
        }
    }
    
    with (o_npc_leif)
    {
        audio_stop_sound(work_sound);
        
        if (!is_player_enemy)
        {
            scr_npc_change_animation(14424);
            image_xscale = -1;
        }
        
        with (o_unit_text)
        {
            if (owner == other.id)
                instance_destroy();
        }
    }
    
    if (scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_WinTheFight") == -1)
    {
        scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_SortOutConflict", -2);
        scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_WinTheFight", 0);
        var _quest_map = scr_quest_get("GatheringFollowersQuartermaster");
        scr_journalDiaryUpdate(_quest_map, true);
    }
    
    scr_dialogue_complete("leifQuarrelSverk00", 1);
    instance_destroy(o_dialogue_start_trigger_leif_quarrel);
}

function scr_npc_lines_verren_caravan_hiring_leif_perpare_merc()
{
    postTakeDamage = function(arg0)
    {
        if (!scr_quest_get_active("GatheringFollowersQuartermaster"))
            exit;
        
        if (scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_WinTheFight") == -1)
            scr_npc_lines_verren_caravan_hiring_leif_start_fight();
    };
    
    attack_tolerance = 0;
}

function scr_npc_lines_verren_caravan_hiring_leif_merc_turn()
{
    if (!scr_quest_get_active("GatheringFollowersQuartermaster"))
        exit;
    
    if (instance_exists(target) && instance_is(target, 3804))
    {
        if (scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_WinTheFight") == -1)
            scr_npc_lines_verren_caravan_hiring_leif_start_fight();
    }
    else if (!instance_is(target, 5376) && scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_WinTheFight") == 0)
    {
        scr_npc_transition_to_enemy(false);
        scr_stateAttackAbs(true);
    }
}

function scr_npc_lines_verren_caravan_hiring_leif_kill_merc()
{
    if (!is_full_destroy)
        exit;
    
    var _count = instance_number(o_npc_leif_merc01) + instance_number(o_npc_leif_merc02);
    scr_npc_lines_verren_caravan_hiring_leif_start_fight();
    
    if (_count <= 1)
    {
        scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_WinTheFight", 1);
        scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_CheckLeif", 0);
        
        with (o_npc_leif)
        {
            scr_npc_transition_to_neutral();
            scr_npc_walk_to_target(282717);
        }
    }
    
    scr_dialogue_complete("leifQuarrelSverk00", true);
}

function scr_npc_lines_verren_caravan_hiring_leif_merc_cutscene()
{
    instance_create_depth(0, 0, 0, o_GatheringFollowers_QuartermasterWalk_controller);
}

function scr_npc_lines_verren_caravan_hiring_leif_merc_cutscene2()
{
    with (o_npc_leif_merc01)
        scr_npc_change_animation(9813, 1, 1, 93);
}

function scr_npc_lines_verren_caravan_hiring_leif_merc_cutscene3()
{
    with (o_npc_leif_merc01)
    {
    }
    
    with (o_npc_leif_merc02)
    {
    }
    
    scr_cutscene_stop(40);
}

function scr_npc_lines_verren_caravan_hiring_alda_start_dialogue(arg0)
{
    var _variables = {};
    scr_dialogue_cutscene_clear_player_effects();
    
    switch (arg0)
    {
        case "cabin_entered":
            _variables.IsEnterCabinState = true;
            break;
        
        case "trap_triggered":
        case "trap_disarmed":
            if (arg0 == "trap_triggered")
                _variables.IsTrapTriggeredState = true;
            
            with (o_npc_alda)
            {
                scr_invis_disable_npc(false);
                scr_npc_set_global_info("current_floor", "S1");
                state = "move_to_player";
                is_dialog = true;
            }
            
            break;
    }
    
    with (o_npc_alda)
    {
        scr_dialogue_start("alda_intro", _variables);
        
        if (arg0 != "cabin_entered")
        {
            if (o_player.x >= (x - 26))
                scr_npc_change_animation(9262, 1, 1, 48);
            else
                scr_npc_change_animation(12628, 1, 1, 48);
        }
    }
    
    with (o_net_trap)
        instance_destroy(id, false);
}

function scr_npc_lines_verren_caravan_hiring_alda_cutscene_1()
{
    with (o_npc_alda)
    {
        scr_npc_change_sprite_idle(16397);
        scr_setside(5376);
        
        with (instance_create_depth(0, 0, 0, o_followers_Alda_walk_disarm))
        {
            target = 607;
            
            if (!scr_instance_exists_in_list(5926, o_player.buffs))
                is_disarm = false;
        }
    }
}

function scr_npc_lines_verren_caravan_hiring_alda_cutscene_2()
{
    if (!instance_exists(o_player))
        exit;
    
    with (o_npc_alda)
    {
        if (room == r_AldaCabin_Inside)
            scr_npc_change_animation(15719, 1, 1, 45);
        else if (sprite_index == s_npc_Alda_houseexitidlebow_R)
            scr_npc_change_animation(16292, 1, 1, 45);
        else
            scr_npc_change_animation(16018, 1, 1, 45);
        
        scr_cutscene_stop(60);
    }
}

function scr_npc_lines_verren_caravan_hiring_alda_cutscene_3()
{
    with (o_npc_alda)
    {
        state = "idle";
        scr_update_FSM_NPC();
        
        with (instance_create_depth(0, 0, 0, o_followers_Alda_walk_home))
            target = 607;
    }
}

function scr_npc_lines_verren_caravan_hiring_alda_cutscene_4()
{
    with (o_npc_alda)
        scr_npc_change_sprite_idle(16397);
    
    with (instance_create_depth(0, 0, 0, o_followers_Alda_walk_disarm))
    {
        is_disarm = false;
        target = 607;
    }
}

function scr_npc_lines_verren_caravan_hiring_alda_reset_room()
{
    var _alda_room = scr_glmap_getLocation("AldaCabin");
    scr_globaltile_reset(_alda_room.x, _alda_room.y, 665);
}

enum UnknownEnum
{
    Value_3 = 3
}
