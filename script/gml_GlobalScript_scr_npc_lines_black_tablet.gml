function scr_npc_lines_black_tablet_variables()
{
    scr_dialogue_variable_set("reward", 1500);
    scr_dialogue_set_text_variable(["blackTabletIntroReward00"], "reward", scr_dialogue_variable_get("reward"));
}

function scr_npc_lines_black_tablet_chapel_cutscene()
{
    with (o_npc_priest_RC)
        scr_npc_change_animation(2659);
    
    with (o_bandit_chapel04)
        scr_camera_set_target(id);
}

function scr_npc_lines_black_tablet_bandit_agro(arg0 = true)
{
    with (arg0 ? 8307 : 3554)
    {
        scr_enemy_stop_animation();
        scr_setside(5376);
        
        if (arg0)
        {
            ai_is_on = true;
            scr_stateAttackAbs(true);
            scr_update_FSM();
            scr_enemy_target_priority_add(o_player.id, 50);
        }
    }
    
    if (arg0)
    {
        with (o_bandit_chapel02)
        {
            var _priest = instance_find(o_npc_priest_RC, 0);
            
            if (_priest)
            {
                scr_enemy_target_priority_add(_priest, 100);
                scr_setside(_priest);
                
                with (_priest)
                    scr_save_damage_received(other.id, 50);
            }
        }
    }
}

function scr_npc_lines_black_tablet_npc_check_kill()
{
    var _priest_dead = scr_dialogue_complete("__blacktablet_priestdead_flag");
    var _captive_dead = scr_dialogue_complete("__blacktablet_captivedead_flag");
    var _bandits_dead = false;
    
    if (!scr_quest_get_progress("BlackTablet", "BlackTablet_Kill"))
    {
        if (instance_is(self, 8307))
            _bandits_dead = instance_number(o_banditQuestBlackTablet) <= 1;
        else
            _bandits_dead = instance_number(o_banditQuestBlackTablet) == 0;
    }
    
    if (object_index == o_npc_priest_RC)
    {
        scr_dialogue_complete("__blacktablet_priestdead_flag", true);
        
        if (!scr_quest_get_progress("BlackTablet", "BlackTablet_PriestSurvival"))
        {
            scr_quest_set_progress("BlackTablet", "BlackTablet_PriestSurvival", -2);
            scr_dialogue_quest_update_journal("BlackTablet");
        }
        
        if (is_player(last_attacker))
            event_user(0);
        
        _priest_dead = true;
    }
    else if (object_index == o_npc_undertaker_RC)
    {
        scr_dialogue_complete("__blacktablet_captivedead_flag", true);
        
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_CheckGrimms") == 0)
        {
            scr_quest_set_progress("BlackTablet", "BlackTablet_CheckGrimms", -2);
            scr_npc_lines_black_tablet_pick_tablet_stage();
        }
        
        if (is_player(last_attacker))
            event_user(0);
        
        _captive_dead = true;
    }
    
    if (_priest_dead)
    {
        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_PriestSurvival", true);
        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_Introduce", true);
        scr_npc_lines_black_tablet_update_preset();
        
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_Talk") == 0)
        {
            scr_quest_set_progress("BlackTablet", "BlackTablet_Talk", -2);
            scr_npc_lines_black_tablet_read_note_stage();
        }
        else if (!scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
        {
            if (!_captive_dead)
                scr_quest_set_progress("BlackTablet", "BlackTablet_Free", 0);
            else if (_bandits_dead)
                scr_npc_lines_black_tablet_read_note_stage();
        }
    }
    
    if (_captive_dead && scr_quest_get_progress("BlackTablet", "BlackTablet_Free") == 0)
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_Free", -2);
        scr_npc_lines_black_tablet_read_note_stage();
    }
    
    if (_bandits_dead || (_priest_dead && _captive_dead))
    {
        if (_bandits_dead)
        {
            scr_globaltile_timestamp_set("quest_corpse_cleanup", scr_timeGetTimestamp());
            scr_quest_set_progress("BlackTablet", "BlackTablet_Kill", 1);
            
            if (_priest_dead && _captive_dead)
                scr_npc_lines_black_tablet_read_note_stage();
            
            scr_npc_lines_black_tablet_fight_over();
        }
        
        if (!_priest_dead && !scr_quest_get_progress("BlackTablet", "BlackTablet_PriestSurvival"))
        {
            scr_quest_set_progress("BlackTablet", "BlackTablet_PriestSurvival", 1);
            scr_quest_set_progress("BlackTablet", "BlackTablet_Introduce", 0);
        }
    }
}

function scr_npc_lines_black_tablet_cemetery_door_check()
{
    if (!scr_quest_get_started("BlackTablet"))
    {
        is_lock = true;
        always_open = false;
        LVL = 100;
        isQuest = true;
    }
    else
    {
        is_lock = false;
        always_open = true;
    }
}

function scr_npc_lines_black_tablet_fight_over()
{
    with (o_npc_priest_RC)
    {
        var _target = 388666;
        time_when_target_out_VSN = 10;
        dialog_id = "crossroad_chapel_intro";
        scr_npc_walk_to_target(_target);
        
        with (_target)
            npc_sprite = 14792;
        
        if (state == "work")
            scr_npc_change_animation(_target.npc_sprite);
    }
}

function scr_npc_lines_black_tablet_priest_start_praying()
{
    with (o_npc_priest_RC)
    {
        var _target = 388666;
        scr_npc_set_global_info("is_praying", true);
        dialog_id = "crossroad_chapel_priest";
        
        with (_target)
            npc_sprite = 16400;
        
        scr_npc_walk_to_target(_target);
    }
}

function scr_npc_lines_black_tablet_priest_end_praying()
{
    with (o_npc_priest_RC)
    {
        if (sprite_index == s_RC_Priest_pray)
        {
            state = "idle";
            scr_update_FSM_NPC();
            state = "move_to_work";
            scr_npc_set_global_info("is_praying", false);
        }
    }
}

function scr_npc_lines_black_tablet_digger_check_drink()
{
    return scr_npc_drunk_zadok_check_drink_item();
}

function scr_npc_lines_black_tablet_digger_drink()
{
    scr_npc_drunk_zadok_drink_consume();
    
    with (o_npc_undertaker_RC)
    {
        var _data = scr_npc_get_global_data();
        
        if (__is_undefined(_data) || _data == -4)
        {
            print_w("NPC global data is undefined");
            break;
        }
        
        ds_map_set(_data, "bonus_repair_price", -0.05);
        ds_map_set(_data, "bonus_selling_price", -0.05);
        scr_npc_change_animation(12716, 1, image_xscale);
    }
}

function scr_npc_lines_black_tablet_update_chapel_exit_target()
{
    target_array = [388668, 388668, 388668, 388668];
}

function scr_npc_lines_black_tablet_digger_exit_cutscene()
{
    with (o_npc_undertaker_RC)
    {
        ai_is_on = true;
        scr_npc_lines_black_tablet_update_chapel_exit_target();
        target = target_array[0];
        state = "idle";
        scr_update_FSM_NPC();
        state = "move_to_work";
        dialog_id = "crossroad_chapel_gravedigger";
        event_user(0);
    }
}

function scr_npc_lines_black_tablet_priest_exit_cutscene(arg0 = true)
{
    with (o_npc_priest_RC)
    {
        __dsDebuggerListClear(myfloor_list);
        ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
        scr_npc_lines_black_tablet_update_chapel_exit_target();
        target = target_array[0];
        state = "idle";
        scr_update_FSM_NPC();
        state = "move_to_work";
        
        if (false && arg0)
        {
            with (instance_create_depth(x, y, 0, o_npc_walk_controller))
            {
                owner = other.id;
                target = other.target;
                
                completion_callback = function()
                {
                    with (owner)
                    {
                        scr_invis_enable_npc(true, true);
                        scr_cutscene_stop();
                    }
                };
            }
            
            var _desired_position = (y div 26) + 1;
            
            with (o_player)
            {
                if ((y div 26) == _desired_position && (x div 26) == (other.x div 26))
                    scr_change_coordinat(x - 26, y);
            }
        }
        else if (scr_is_cutscene())
        {
            scr_cutscene_stop();
        }
    }
    
    with (o_npc_undertaker_RC)
        scr_npc_set_global_info("current_floor", "S1");
    
    scr_camera_set_target(5376);
}

function scr_cutscene_black_tablet_create_bolt_shot()
{
    scr_cutscene_stop(40);
    var _type = "o_inv_leafshaped_bolts";
    var _bolt = ds_map_find_value(global.missleData, _type);
    
    if (!is_array(_bolt))
    {
        print_w("Invalid or no missile data for", _type);
        exit;
    }
    
    var _target = instance_find(o_bandit_chapel04, 0);
    
    if (!instance_exists(_target))
    {
        _target = instance_nearest(x, y, o_banditQuestBlackTablet);
        
        if (!instance_exists(_target))
            exit;
    }
    
    var _missleSprite = _bolt[0];
    var _usedObject = _bolt[1];
    var _microBuff = _bolt[2];
    var _lootObject = _bolt[4];
    
    with (instance_create_depth(x, y - 6.5, 0, o_arrow))
    {
        sprite_index = _missleSprite;
        used_object_index = _usedObject;
        loot_object = _lootObject;
        target = _target;
        scr_rest_disable(_target);
        owner = other.id;
        event_perform(ev_alarm, 0);
        alarm[0] = -1;
        isSlingAmmo = false;
        isQuestInstantKill = true;
        target_x += 12;
        scr_skill_call_passive(6502, owner, _target);
        scr_audio_play_at(choose(1326, 1327));
    }
    
    with (_target)
    {
        scr_enemy_start_animation(14497);
        scr_setside(other.id, true);
    }
}

function scr_cutscene_black_tablet_bandit_headshot()
{
    headshot_anim_triggered = true;
    image_index = 6;
    
    if (death_sound != -4)
    {
        scr_audio_play_at(death_sound);
        death_sound = -4;
    }
    
    if (emo_death_sound != -4)
    {
        scr_audio_play_at(emo_death_sound);
        emo_death_sound = -4;
    }
}

function scr_npc_lines_black_tablet_reward_common(arg0)
{
    var _town = scr_glmap_getLocation("RottenWillow");
    var _reputation = scr_globaltile_reputation_calc(arg0);
    
    if (arg0 != 0)
    {
        scr_globaltile_reputation_update(_reputation, _town.x, _town.y);
        var _key = arg0 ? "quest" : "questFail";
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate(_key, _reputation, "N/A", "BlackTablet"), _town.x, _town.y);
    }
    
    with (o_npc_lowcrey)
        can_start_quest_dialogue = false;
    
    scr_npc_lines_black_tablet_reset_timer();
}

function scr_npc_lines_black_tablet_digger_reward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        repeat (4)
            scr_inventory_add_item(5231);
        
        scr_inventory_add_item(5226);
        scr_inventory_add_item(5178);
        
        repeat (2)
            scr_inventory_add_item(5182);
        
        repeat (2)
            scr_inventory_add_item(5186);
    }
}

function scr_npc_lines_black_tablet_is_ritual_stage()
{
    return scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnRelicPriest") && !scr_npc_lines_black_tablet_is_ritual_complete() && !scr_npc_lines_black_tablet_is_ritual_failed();
}

function scr_npc_lines_black_tablet_is_ritual_failed()
{
    return scr_quest_get_progress("BlackTablet", "BlackTablet_StartRitual") >= 0 && scr_dialogue_complete("__blacktablet_priestdead_flag");
}

function scr_npc_lines_black_tablet_is_ritual_complete()
{
    return scr_quest_get_progress("BlackTablet", "BlackTablet_CompleteRitual") >= 1;
}

function scr_npc_lines_black_tablet_check_tabula_pickup_preset_change_blocker()
{
    if (scr_npc_lines_black_tablet_is_ritual_complete() || scr_npc_lines_black_tablet_is_ritual_failed())
    {
        if (!scr_dialogue_complete("__blacktablet_pickedrelicritual_flag"))
            return true;
    }
    
    return false;
}

function scr_npc_lines_black_tablet_update_preset(arg0 = false)
{
    ds_map_delete(global.characterDataMap, "questBlackTabletOutcomeTimestamp");
    var _room_type = -1;
    
    if (scr_npc_lines_black_tablet_is_ritual_complete() && !scr_npc_lines_black_tablet_is_ritual_failed())
        _room_type = 1056;
    else
        _room_type = 1055;
    
    var _location = scr_glmap_getLocation("RoadsideCemetery");
    var _lx = _location.x;
    var _ly = _location.y;
    
    if ((arg0 || scr_globaltile_get("Location") != "RoadsideCemetery") && !scr_npc_lines_black_tablet_check_tabula_pickup_preset_change_blocker())
    {
        if (scr_globaltile_get("room_type", _lx, _ly) != room_get_name(_room_type))
        {
            print_i("RoadsideChapel preset is now changed to", room_get_name(_room_type));
            scr_globaltile_reset(_lx, _ly, _room_type);
            scr_globaltile_set("isOpen", true, _lx, _ly);
        }
    }
    else if (!ds_map_exists(global.characterDataMap, "questBlackTabletOutcomeTimestamp"))
    {
        var _ts = scr_timeGetTimestamp();
        ds_map_replace(global.characterDataMap, "questBlackTabletOutcomeTimestamp", _ts);
        print_i("RoadsideChapel preset replacement timer activated");
    }
}

function scr_npc_lines_black_tablet_is_enemy_present()
{
    return instance_exists(c_ghoul) || instance_exists(c_zombie) || instance_exists(o_necrophagy);
}

function scr_npc_lines_black_tablet_undertaker_camera_control()
{
    with (o_npc_undertaker_RC)
    {
        if (!scr_enemy_vision_check(5376))
            scr_camera_set_target(5376);
        else
            scr_camera_set_target(id);
    }
}

function scr_npc_lines_black_tablet_ritual_failure(arg0 = false, arg1 = true)
{
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_ReturnRelicPriest", true);
    
    if (arg0)
    {
        scr_dialogue_complete("__blacktablet_priestdead_flag", true);
        scr_dialogue_complete("__blacktablet_captivedead_flag", true);
        
        with (o_npc_priest_RC)
            event_user(6);
        
        with (o_npc_undertaker_RC)
            event_user(6);
        
        scr_npc_lines_black_tablet_update_preset();
        scr_npc_lines_black_tablet_dungeon_close();
    }
    else
    {
        var _ts = scr_timeGetTimestamp();
        ds_map_replace(global.characterDataMap, "questBlackTabletOutcomeTimestamp", _ts);
        
        with (o_npc_undertaker_RC)
            __update_ritual_target_sprite();
    }
    
    if (arg1 && scr_quest_get_progress("BlackTablet", "BlackTablet_FirstWave") >= 0)
    {
        instance_create_depth(0, 0, 0, o_BlackTablet_ritual_failure_trigger);
        scr_npc_lines_black_tablet_update_preset();
        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_FirstWave", true);
        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_SecondWave", true);
        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_ThirdWave", true);
        
        if (!scr_dialogue_complete("__blacktablet_captivedead_flag"))
            scr_quest_set_progress("BlackTablet", "BlackTablet_CheckGrimms", 0);
        
        with (o_aeontabula_ritual)
        {
            if (sprite_index == s_ritual_aeontabula)
            {
                sprite_index = s_ritual_aeontabula_end;
                image_speed = 1;
                image_index = 0;
                scr_disable_lt();
            }
        }
    }
    
    instance_destroy(o_BlackTablet_ritual_controller);
    scr_globaltile_delete("quest_turn_counter");
}

function scr_cutscene_black_tablet_ritual_end()
{
    if (!instance_exists(o_BlackTablet_ritual_end_cutscene))
        instance_create_depth(0, 0, 0, o_BlackTablet_ritual_end_cutscene);
}

function scr_cutscene_black_tablet_ritual_end_undertaker_change_focus()
{
    with (o_BlackTablet_ritual_end_cutscene)
    {
        scr_close_dialog();
        
        with (o_aeontabula_ritual)
            scr_camera_set_target(id);
        
        scr_cutscene_start();
        
        with (o_bottompanel)
            event_perform(ev_step, ev_step_begin);
    }
}

function scr_npc_lines_black_tablet_ritual_complete()
{
    with (o_npc_undertaker_RC)
    {
        __update_ritual_target_sprite();
        scr_npc_restock(true);
    }
    
    scr_dialogue_complete("__blacktablet_priestrelicfailed_flag", false);
    var _ts = scr_timeGetTimestamp();
    ds_map_replace(global.characterDataMap, "questBlackTabletOutcomeTimestamp", _ts);
    scr_globaltile_timestamp_set("quest_corpse_cleanup", scr_timeGetTimestamp());
    scr_globaltile_delete("quest_turn_counter");
}

function scr_npc_lines_black_tablet_ritual_cutscene_1()
{
    with (o_npc_priest_RC)
        scr_npc_change_animation(16639);
    
    with (o_music_controller)
    {
        audio_sound_gain(main_snd, 0, 2000);
        is_deactivated = true;
    }
}

function scr_npc_lines_black_tablet_ritual_start()
{
    scr_quest_set_progress("BlackTablet", "BlackTablet_PrepareRitual", 1);
    scr_quest_set_progress("BlackTablet", "BlackTablet_StartRitual", 1);
    scr_quest_set_progress("BlackTablet", "BlackTablet_FirstWave", 0);
    
    with (o_npc_undertaker_RC)
    {
        __update_ritual_target_sprite();
        state = "move_to_work";
        scr_update_FSM_NPC();
    }
    
    with (o_BlackTablet_ritual_controller)
    {
        is_activate = true;
        event_user(0);
    }
    
    with (o_music_controller)
    {
        is_deactivated = false;
        event_user(1);
    }
}

function scr_npc_lines_black_tablet_ritual_check_leave_location()
{
    with (o_BlackTablet_ritual_end_cutscene)
        instance_destroy();
    
    with (o_quest_location_trigger_BlackTablet_Kill)
        event_user(0);
}

function scr_npc_lines_black_tablet_reward_1()
{
    scr_npc_lines_black_tablet_variables();
    scr_npc_lines_black_tablet_reward_common(1000);
    var _reward = scr_dialogue_variable_get("reward");
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_weapon("Pagan Pendant");
        scr_reward_ext(_reward, true, id);
    }
}

function scr_npc_lines_black_tablet_reward_2()
{
    scr_npc_lines_black_tablet_variables();
    var _reward = scr_dialogue_variable_get("reward");
    scr_npc_lines_black_tablet_reward_common(500);
    scr_reward_ext(_reward, true);
}

function scr_npc_lines_black_tablet_reward_3()
{
    scr_npc_lines_black_tablet_variables();
    scr_npc_lines_black_tablet_reward_common(100);
    var _reward = scr_dialogue_variable_get("reward");
    scr_reward_ext(math_round(_reward * 0.5), true);
}

function scr_npc_lines_black_tablet_priest_reward_common()
{
    scr_quest_set_progress("BlackTablet", "BlackTablet_CompleteRitual", 1);
    scr_quest_set_progress("BlackTablet", "BlackTablet_PickTablet", 0);
    
    with (o_npc_priest_RC)
    {
        scr_npc_lines_black_tablet_ritual_complete_update_target();
        scr_npc_persistent_animation_reset();
    }
}

function scr_npc_lines_black_tablet_priest_reward_1()
{
    scr_npc_lines_black_tablet_priest_reward_common();
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(998);
        scr_inventory_add_item(1293);
        scr_inventory_add_item(9089);
    }
}

function scr_npc_lines_black_tablet_priest_reward_2()
{
    scr_npc_lines_black_tablet_priest_reward_common();
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_weapon("Priest Crossbow");
    
    with (o_npc_priest_RC)
    {
        scr_enemy_range_disable();
        scr_stateIdle();
        scr_update_FSM_NPC();
        scr_npc_walk_to_target(218705);
    }
    
    scr_dialogue_complete("__blacktablet_priestgavecrossbow_flag", true);
}

function scr_npc_lines_black_tablet_priest_reward_3()
{
    scr_npc_lines_black_tablet_priest_reward_common();
    ds_map_set(global.characterDataMap, "blackTabletPriestBlessingBuff", true);
    
    with (o_b_bless)
        event_perform(ev_alarm, 2);
    
    with (o_b_bless_dwarf)
        event_perform(ev_alarm, 2);
    
    with (o_b_bless_elf)
        event_perform(ev_alarm, 2);
}

function scr_npc_lines_black_tablet_check_bless_boost()
{
    if (ds_map_find_value(global.characterDataMap, "blackTabletPriestBlessingBuff") && !scr_dialogue_complete("__blacktablet_priestdead_flag"))
        return true;
    
    return false;
}

function scr_npc_lines_black_tablet_dungeon_update()
{
    var _dungeonData = scr_glmap_getLocation("AbadonedCrypt07");
    var _globalX = _dungeonData.x;
    var _globalY = _dungeonData.y;
    var _mobTier = scr_globalmapGetMobTierRangeByDungeonTier(3);
    scr_globaltile_dungeon_set("dungeon_amountFloors_previous", scr_globaltile_dungeon_get("dungeon_amountFloors", _globalX, _globalY), _globalX, _globalY);
    scr_globaltile_dungeon_set("dungeon_tier_previous", scr_globaltile_dungeon_get("dungeon_tier", _globalX, _globalY), _globalX, _globalY);
    scr_globaltile_dungeon_set("mob_lvl_min_previous", scr_globaltile_dungeon_get("mob_lvl_min", _globalX, _globalY), _globalX, _globalY);
    scr_globaltile_dungeon_set("mob_lvl_max_previous", scr_globaltile_dungeon_get("mob_lvl_max", _globalX, _globalY), _globalX, _globalY);
    scr_dungeon_reset_special(_globalX, _globalY, true);
    scr_globaltile_dungeon_set("dungeon_amountFloors", 1, _globalX, _globalY);
    scr_globaltile_dungeon_set("dungeon_tier", 3, _globalX, _globalY);
    scr_globaltile_dungeon_set("mob_lvl_min", _mobTier.Min, _globalX, _globalY);
    scr_globaltile_dungeon_set("mob_lvl_max", _mobTier.Max, _globalX, _globalY);
    scr_globaltile_dungeon_set("dungeon_modification", "N/A", _globalX, _globalY);
    scr_dungeon_boss_init(-4, object_get_name(o_desecrator), _globalX, _globalY);
}

function scr_npc_lines_black_tablet_dungeon_close()
{
    var _dungeonData = scr_glmap_getLocation("AbadonedCrypt07");
    var _globalX = _dungeonData.x;
    var _globalY = _dungeonData.y;
    
    if (scr_globaltile_dungeon_get("black_tablet", _globalX, _globalY))
    {
        scr_globaltile_dungeon_set("dungeon_is_open", false, _globalX, _globalY);
        scr_globaltile_dungeon_set("is_quest_dungeon", false, _globalX, _globalY);
        scr_globaltile_dungeon_set("dungeon_amountFloors", scr_globaltile_dungeon_get("dungeon_amountFloors_previous", _globalX, _globalY), _globalX, _globalY);
        scr_globaltile_dungeon_set("dungeon_tier", scr_globaltile_dungeon_get("dungeon_tier_previous", _globalX, _globalY), _globalX, _globalY);
        scr_globaltile_dungeon_set("mob_lvl_min", scr_globaltile_dungeon_get("mob_lvl_min_previous", _globalX, _globalY), _globalX, _globalY);
        scr_globaltile_dungeon_set("mob_lvl_max", scr_globaltile_dungeon_get("mob_lvl_max_previous", _globalX, _globalY), _globalX, _globalY);
        scr_globaltile_dungeon_delete("dungeon_amountFloors_previous", _globalX, _globalY);
        scr_globaltile_dungeon_delete("dungeon_tier_previous", _globalX, _globalY);
        scr_globaltile_dungeon_delete("mob_lvl_min_previous", _globalX, _globalY);
        scr_globaltile_dungeon_delete("mob_lvl_max_previous", _globalX, _globalY);
        scr_globaltile_dungeon_delete("black_tablet", _globalX, _globalY);
        scr_dungeon_reset_time(_globalX, _globalY);
    }
}

function scr_npc_lines_black_tablet_read_book()
{
    scr_dialogue_complete("__blacktablet_bookread_flag", true);
    
    if (!scr_npc_lines_black_tablet_is_ritual_complete() && !scr_npc_lines_black_tablet_is_ritual_failed())
    {
        scr_npc_lines_black_tablet_dungeon_update();
        
        with (o_player)
            scr_everyPlayerTurnQuestTriggers();
        
        scr_npc_lines_black_tablet_start_timer();
    }
}

function scr_npc_lines_black_tablet_change_time()
{
    with (o_time_controller)
    {
        ds_map_replace(global.timeDataMap, "hours", 0);
        ds_map_replace(global.timeDataMap, "minues", 0);
        event_user(4);
    }
}

function scr_npc_lines_black_tablet_digger_wake_from_coma()
{
    with (o_npc_undertaker_RC)
    {
        if (!scr_npc_wake_from_coma(id, 0.5))
            break;
        
        scr_npc_change_animation(14902);
    }
}

function scr_npc_lines_black_tablet_ritual_priest_death_1()
{
    with (o_npc_priest_RC)
        scr_npc_change_animation(12867);
}

function scr_npc_lines_black_tablet_ritual_priest_death_2()
{
    scr_dialogue_complete("blackTabletRitualFailPriest00", true);
    
    with (o_npc_priest_RC)
        event_user(6);
    
    if (!instance_exists(o_npc_undertaker_RC) || o_npc_undertaker_RC.state == "KO")
    {
        scr_npc_lines_black_tablet_ritual_failure();
        scr_npc_lines_black_tablet_pick_tablet_stage();
        scr_close_dialog();
    }
}

function scr_npc_lines_black_tablet_ritual_complete_update_target()
{
    if (instance_is(self, 3274) && room == r_RoadsideCemeteryMid)
    {
        __dsDebuggerListClear(myfloor_list);
        ds_list_add(myfloor_list, "H1", "H1", "H1", "H2");
        scr_npc_walk_to_target(218705);
        ai_is_on = true;
    }
    else if (instance_is(self, 3159))
    {
        __dsDebuggerListClear(myfloor_list);
        
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_PriestSurvival") == -2 || scr_npc_lines_black_tablet_is_ritual_failed())
        {
            ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
            target_array = [218706, 218706, 218706, 218706];
        }
        else
        {
            ds_list_add(myfloor_list, "S1", "S1", "H1", "H1");
            target_array = [218708, 218707, 218706, 218706];
        }
    }
}

function scr_npc_lines_black_tablet_start_timer()
{
    scr_quest_set_timestamp("BlackTablet", scr_timeGetTimestamp());
}

function scr_npc_lines_black_tablet_reset_timer()
{
    scr_quest_set_timestamp("BlackTablet", -4);
}

function scr_npc_lines_black_tablet_is_tabula_lost()
{
    if (scr_dialogue_complete("__blacktablet_relicobtained_flag") || scr_dialogue_complete("__blacktablet_reliclost_flag"))
    {
        var _result = scr_instance_exists_item(556, "count", false, UnknownEnum.Value_8);
        return _result <= 0 && !instance_exists(o_loot_aeon_tabula);
    }
    
    return false;
}

function scr_npc_lines_black_tablet_lowcrey_failure(arg0)
{
    with (o_npc_lowcrey)
    {
        var _duration = 10080;
        scr_npc_set_global_info("bt_failure_dialog_time", scr_timeGetTimestamp() + _duration);
        dialog_id = "crossroad_chapel_lowcrey_fail";
    }
    
    scr_npc_lines_black_tablet_reward_common(arg0);
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal") != -1)
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", -2);
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicLowcrey", -1);
    }
    else
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicLowcrey", -2);
    }
    
    scr_quest_discard("BlackTablet", true);
}

function scr_npc_lines_black_tablet_lowcrey_failure_return_relic()
{
    var _town = scr_glmap_getLocation("RottenWillow");
    var _reputation = scr_globaltile_reputation_get(_town.x, _town.y);
    var _reputation_diff = 3000 - _reputation;
    
    if (_reputation_diff > 0)
    {
        scr_globaltile_reputation_update(_reputation_diff, _town.x, _town.y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation_diff, "N/A", "BlackTablet"), _town.x, _town.y);
    }
    
    scr_npc_lines_black_tablet_variables();
    var _reward = scr_dialogue_variable_get("reward");
    scr_reward_ext(math_round(_reward * 0.25));
    
    with (o_npc_lowcrey)
    {
        dialog_id = "willow_lowcrey";
        scr_npc_delete_global_info("bt_failure_dialog_time");
        can_start_quest_dialogue = false;
    }
    
    scr_quest_set_complete("BlackTablet");
}

function scr_npc_lines_black_tablet_remove_player_traps()
{
    array_foreach([7934, 7940, 9435, 3511], function(arg0)
    {
        with (arg0)
        {
            if (instance_is(self, 7931) && faction_key != "Player")
                continue;
            
            if (variable_instance_exists(id, "destroyDustAvailable"))
                destroyDustAvailable = false;
            
            if (variable_instance_exists(id, "create_corpse"))
                create_corpse = false;
            
            if (variable_instance_exists(id, "death_sound"))
                death_sound = -4;
            
            instance_destroy();
        }
    });
}

function scr_npc_lines_black_tablet_read_note_stage()
{
    print_i("ReadNote active", scr_quest_get_progress("BlackTablet", "BlackTablet_ReadNote"));
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReadNote") == -1)
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReadNote", 0);
        scr_npc_lines_black_tablet_start_timer();
    }
}

function scr_npc_lines_black_tablet_pick_tablet_stage()
{
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_PickTablet") == -1)
        scr_quest_set_progress("BlackTablet", "BlackTablet_PickTablet", 0);
    
    with (o_aeontabula_ritual)
    {
        scr_npc_lines_black_tablet_start_timer();
        scr_questItemRetrievalInit("BlackTablet", "BlackTablet_PickTablet");
        scr_questItemRetrievalUpdateInfo();
        event_user(0);
    }
}

function scr_npc_lines_black_tablet_kill_npcs(arg0, arg1 = false)
{
    var _object = 3274;
    var _door = 5089;
    random_set_seed(global.seed);
    
    repeat (2)
    {
        with (_object)
        {
            var _flag_key = (_object == 3159) ? "__blacktablet_captivedead_flag" : "__blacktablet_priestdead_flag";
            
            if (!arg1 && !scr_dialogue_complete(_flag_key))
                break;
            
            if (arg0 && instance_exists(_door))
            {
                repeat (100)
                {
                    var _px, _py;
                    
                    if (_object == 3159)
                    {
                        _px = (x div 26) + irandom_range(-1, 1);
                        _py = (y div 26) + irandom_range(-1, 2);
                    }
                    else
                    {
                        _px = (lerp(x, _door.x, 0.3) div 26) + irandom_range(-4, 1);
                        _py = (lerp(y, _door.y, 0.3) div 26) + irandom_range(-3, 1);
                    }
                    
                    if (astar_get_cell(o_controller.newgrid, _px, _py) != -1)
                    {
                        scr_invisible_teleport((_px * 26) + 13, (_py * 26) + 13);
                        break;
                    }
                }
            }
            
            if (is_method(loot_script))
                loot_script();
            
            death_sound = -4;
            emo_death_sound = -4;
            scr_delete_npc("any");
            scr_npc_lines_black_tablet_npc_check_kill();
            instance_destroy_enemy_not_execute(true, true);
        }
        
        _object = 3159;
    }
    
    with (o_loot)
    {
        x = targ_x + hspeed;
        y = targ_y + vspeed;
        event_user(2);
    }
    
    randomize();
}

function scr_npc_lines_black_tablet_ruin_priest_route()
{
    if (scr_dialogue_complete("__blacktablet_priestattacked_flag") || !scr_quest_get_progress("BlackTablet", "BlackTablet_PriestSurvival") || scr_isSafeLocation())
        exit;
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_Talk") == 0 || scr_quest_get_progress("BlackTablet", "BlackTablet_Introduce") == 0)
    {
        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_Talk", true);
        scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_Introduce", true);
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReadNote", 0);
    }
    
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_ReturnRelicPriest", true);
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_WaitForNight", true);
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_PrepareRitual", true);
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_CheckGrimms", true);
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_Introduce", true);
    
    if (scr_dialogue_complete("__blacktablet_relicobtained_flag") && scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal") == -1)
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", 0);
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicLowcrey", -1);
    }
    
    with (o_npc_priest_RC)
    {
        if (HP > 0)
            scr_npc_transition_to_enemy(true);
    }
    
    with (o_npc_undertaker_RC)
    {
        if (HP > 0 && scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
            scr_npc_transition_to_enemy(true);
    }
    
    print_i("Priest route ruined. Activating preset replacement");
    ds_map_replace(global.characterDataMap, "questBlackTabletOutcomeTimestamp", scr_timeGetTimestamp());
    scr_dialogue_complete("__blacktablet_priestattacked_flag", true);
}

enum UnknownEnum
{
    Value_8 = 8
}
