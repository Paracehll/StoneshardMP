function scr_sessionDataInit()
{
    global.locationRoomEntityStringList = __dsDebuggerListCreate();
    global.locationRoomEntityHashList = __dsDebuggerListCreate();
    global.light_player_speech_cd = 0;
    global.open_spells = 0;
    global.open_spells_arcane = 0;
    global.open_spells_sorcery = 0;
    global.open_spells_passive = 0;
    global.open_utility_skills = 0;
    global.open_weapon_skills = 0;
    global.open_weapon_one_hand_skills = 0;
    global.open_ranged_skill = 0;
    global.open_survival_skill = 0;
    global.open_dual_skill = 0;
    global.open_spells_offensive = 0;
    global.open_armor_skill = 0;
    global.HP = -1;
    global.MP = -1;
    global.TestModificationHighlight = [];
    global.floor_counter = 0;
    global.contract_scouts_alive_npc_chance = 5;
    global.is_attack_spell = false;
    global.enemyChasePattern = "horizontal";
    global.turns = -1;
    global.contrattack = false;
    global.enemy_death_count = 0;
    global.showHighlightBar = false;
    global.music_position_map = 0;
    __dsDebuggerListClear(global.agred_enemy_list);
    global.backfire_cd = 0;
    global.onPlayerEffectsList = scr_onUnitEffectsListCreate();
    global.player_animations_list = __dsDebuggerListCreate();
    global.steam_richpresence_session_ready = true;
    texture_prefetch("Effects");
    global.achRightBackatYou = false;
    global.achFetchThis = 0;
    global.glmapPanelsVisible = true;
    global.glmapLegendVisible = false;
    global.glmapScale = 1;
    global.glmapGridX = -1;
    global.glmapGridY = -1;
    global.glmapOffsetX = 0;
    global.glmapOffsetY = 0;
    global.glmapUserMarkX = -4;
    global.glmapUserMarkY = -4;
    global.characterMenuTab = 0;
    global.characterMenuTabPrevious = -1;
    global.characterMenuScrolledHeightArray = [0, 0, 0, 0];
    global.journalMode = -1;
    global.journalTab = [0, 3];
    global.journalTabPrevious = [-1, -1];
    global.journalButtonKeysArray = ["N/A", "N/A", "N/A", "N/A", "N/A", "N/A"];
    global.journalScrolledWidthLeftArray = [0, 0, 0, 0, 0, 0];
    global.journalScrolledHeightLeftArray = [0, 0, 0, 0, 0, 0];
    global.journalScrolledWidthRightArray = [0, 0, 0, 0, 0, 0];
    global.journalScrolledHeightRightArray = [0, 0, 0, 0, 0, 0];
    global.craftingFoodMenuRecipeKey = "N/A";
    global.craftingFoodMenuScrolledHeight = 0;
    global.craftingConsumsMenuRecipeKey = "N/A";
    global.craftingConsumsMenuScrolledHeight = 0;
    global.actionsLogTurn = 0;
    global.actionsLogTurnPrevious = -1;
    
    if (!instance_exists(o_actionsLog))
        instance_create_depth(-50, -50, 0, o_actionsLog);
    
    global.phaseSound = -4;
    global.peakSound = -4;
    global.windSound = -4;
    scr_locationRoomPresetEntityInit();
    scr_locationPositionFloorInit();
    scr_quest_definitions_create(global.is_load_game);
    audio_sound_gain(snd_crawler_cough_3, 0, 2000);
    
    if (!instance_exists(o_time_controller))
        instance_create_depth(-50, -50, 0, o_time_controller);
    
    if (!instance_exists(o_music_controller))
    {
        with (instance_create_depth(-50, -50, 0, o_music_controller))
            stop_music = true;
    }
    
    if (!instance_exists(o_player_observer))
        instance_create_depth(-50, -50, 0, o_player_observer);
    
    if (!instance_exists(o_enemyTransitionsController))
        instance_create_depth(-50, -50, 0, o_enemyTransitionsController);
    
    if (!instance_exists(o_atlasRenderController))
        instance_create_depth(-50, -50, 0, o_atlasRenderController);
    
    if (!instance_exists(o_unitsRenderController))
        instance_create_depth(-50, -50, 0, o_unitsRenderController);
    
    if (!(0 || global.playerGridX == -4))
    {
        scr_caravanEventDataBase();
        
        if (global.is_load_game && __is_undefined(ds_map_find_value(global.characterDataMap, "caravanEventStoreVersionCheck")))
        {
            if (scr_quest_get_complete("questManticore") || scr_quest_get_progress("questManticore", "questManticore_BringCradle"))
                scr_caravanEventRemoveSceneFromEventList("alda_manticore");
            
            ds_list_shuffle(global.caravan_events);
            ds_list_shuffle(global.caravan_scenes);
        }
        
        ds_map_set(global.characterDataMap, "caravanEventStoreVersionCheck", true);
    }
}
