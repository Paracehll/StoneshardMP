function scr_characterMapInit()
{
    if (variable_global_exists("__smh_scr_characterMapInit"))
    {
        if (global.__smh_scr_characterMapInit)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_characterMapInit", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (global.is_load_game)
    {
        global.characterDataMap = ds_map_find_value(global.saveDataMap, "characterDataMap");
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "lock_attack"));
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "lock_turn"));
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "lock_items"));
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "lock_skills"));
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "lock_spells"));
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "lock_regen"));
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "inversion"));
        __dsDebuggerListClear(ds_map_find_value(global.characterDataMap, "lock_mana_regen"));
        global.player_class = __asset_get_index(ds_map_find_value(global.characterDataMap, "playerClass"));
        global.playerGridX = ds_map_find_value(global.characterDataMap, "playerGridX");
        global.playerGridY = ds_map_find_value(global.characterDataMap, "playerGridY");
        global.timeLevel = ds_map_find_value_ext(global.characterDataMap, "statsTimeLevel", 0);
        var _classMap = ds_map_find_value(global.classesMap, object_get_name(global.player_class));
        ds_map_set(global.characterDataMap, "raceKey", ds_map_find_value(_classMap, "raceKey"));
        ds_map_set(global.characterDataMap, "countryKey", ds_map_find_value(_classMap, "countryKey"));
        
        if (!ds_map_exists(global.characterDataMap, "enemiesTransition"))
            ds_map_add_list(global.characterDataMap, "enemiesTransition", __dsDebuggerListCreate());
        
        if (!ds_map_exists(global.characterDataMap, "enemiesTransitionPoints"))
            ds_map_add_list(global.characterDataMap, "enemiesTransitionPoints", __dsDebuggerListCreate());
        
        if (__is_undefined(ds_map_find_value(global.characterDataMap, "Theory_&_Praxis_Treatise")))
            ds_map_add(global.characterDataMap, "Theory_&_Praxis_Treatise", 0);
        
        if (__is_undefined(ds_map_find_value(global.characterDataMap, "Theory_&_Praxis_Skills")))
            ds_map_add(global.characterDataMap, "Theory_&_Praxis_Skills", 0);
        
        if (__is_undefined(ds_map_find_value(global.characterDataMap, "Around_Aldor")))
            ds_map_set(global.characterDataMap, "Around_Aldor", 0);
        
        if (!ds_map_exists(global.characterDataMap, "psyData"))
            ds_map_add_map(global.characterDataMap, "psyData", scr_psy_data_create());
        
        var _list = scr_atr("recipesConsumsOpened");
        
        if (ds_list_find_index(_list, "hay") < 0)
            ds_list_add(_list, "hay");
        
        ds_map_fields_validate(ds_map_find_value(global.characterDataMap, "psyData"), global.psyDataDefault);
    }
    else
    {
        global.characterDataMap = __dsDebuggerMapCreate();
        global.timeLevel = 0;
        ds_map_add_list(global.characterDataMap, "contract_list", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "npcTypeList", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "usedFoodTypes", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "usedAlcoTypes", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "usedDrugsTypes", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "collectedHerbsTypes", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "specialItemsPool", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "enemyTypeList", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "Books_Read", __dsDebuggerListCreate());
        ds_map_add_map(global.characterDataMap, "Dialogue_Complete", __dsDebuggerMapCreate());
        var _recipesFoodOpenedList = __dsDebuggerListCreate();
        var _recipesConsumsOpenedList = __dsDebuggerListCreate();
        var _recipesConsumsXpList = __dsDebuggerListCreate();
        var _recipesIterableArray = [global.recipes_food_data, _recipesFoodOpenedList, global.recipes_consums_data, _recipesConsumsOpenedList];
        var _recipesIterableArrayLength = array_length(_recipesIterableArray);
        
        for (var _i = 0; _i < _recipesIterableArrayLength; _i += 2)
        {
            var _recipesDataMap = _recipesIterableArray[_i];
            var _recipesOpenedList = _recipesIterableArray[_i + 1];
            var _recipesKeysArray = ds_map_keys_to_array(_recipesDataMap);
            var _recipesKeysArrayLength = array_length(_recipesKeysArray);
            
            for (var _j = 0; _j < _recipesKeysArrayLength; _j++)
            {
                var _recipeKey = _recipesKeysArray[_j];
                
                if (ds_map_find_value(ds_map_find_value(_recipesDataMap, _recipeKey), "SOURCE") == "Base Recipe")
                    ds_list_add(_recipesOpenedList, _recipeKey);
            }
        }
        
        ds_map_add_list(global.characterDataMap, "recipesFoodOpened", _recipesFoodOpenedList);
        ds_map_add_list(global.characterDataMap, "recipesConsumsOpened", _recipesConsumsOpenedList);
        ds_map_add_list(global.characterDataMap, "recipesConsumsXpList", _recipesConsumsXpList);
        var _bodyPartsMap = __dsDebuggerMapCreate();
        ds_map_add(_bodyPartsMap, "head", 100);
        ds_map_add(_bodyPartsMap, "tors", 100);
        ds_map_add(_bodyPartsMap, "lhand", 100);
        ds_map_add(_bodyPartsMap, "rhand", 100);
        ds_map_add(_bodyPartsMap, "legs", 100);
        ds_map_add(_bodyPartsMap, "rlegs", 100);
        ds_map_add_map(global.characterDataMap, "Body", _bodyPartsMap);
        ds_map_add_map(global.characterDataMap, "usedConsum", __dsDebuggerMapCreate());
        ds_map_add_map(global.characterDataMap, "craftFoodMap", __dsDebuggerMapCreate());
        ds_map_add_list(global.characterDataMap, "buffs", __dsDebuggerListCreate());
        ds_map_add(global.characterDataMap, "checkpointLocation", room_get_name(r_taverninside2floor));
        ds_map_add(global.characterDataMap, "bHp", 0);
        ds_map_add(global.characterDataMap, "bMp", 0);
        ds_map_add(global.characterDataMap, "bCRT", 0);
        ds_map_add(global.characterDataMap, "bCRTD", 0);
        ds_map_add(global.characterDataMap, "bFMB", 0);
        ds_map_add(global.characterDataMap, "bVSN", 0);
        ds_map_add(global.characterDataMap, "bSavvy", 0);
        ds_map_add_map(global.characterDataMap, "psyData", scr_psy_data_create());
        ds_map_add(global.characterDataMap, "bMP_Restoration", 0);
        ds_map_add(global.characterDataMap, "bEVS", 0);
        ds_map_add(global.characterDataMap, "bmax_hp", 0);
        ds_map_add_list(global.characterDataMap, "lock_attack", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "lock_turn", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "lock_items", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "lock_skills", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "lock_regen", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "inversion", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "lock_mana_regen", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "lock_spells", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "perksList", __dsDebuggerListCreate());
        ds_map_add(global.characterDataMap, "Head", "s_VerrenHead");
        ds_map_add(global.characterDataMap, "BodySprite", sprite_get_name(s_human_male));
        ds_map_add(global.characterDataMap, "CorpseSprite", sprite_get_name(s_player_dead));
        ds_map_add(global.characterDataMap, "Block_RecoveryStatus", 1);
        ds_map_add(global.characterDataMap, "LVL", 1);
        ds_map_add(global.characterDataMap, "XP", 0);
        ds_map_add(global.characterDataMap, "OldXP", 0);
        ds_map_add(global.characterDataMap, "AP", 0);
        ds_map_add(global.characterDataMap, "SP", 2);
        ds_map_add(global.characterDataMap, "Hunger", 0);
        ds_map_add(global.characterDataMap, "Pain", 0);
        ds_map_add(global.characterDataMap, "Thirsty", 0);
        ds_map_add(global.characterDataMap, "Intoxication", 0);
        ds_map_add(global.characterDataMap, "Morale", 100);
        ds_map_add(global.characterDataMap, "Sanity", 100);
        ds_map_add(global.characterDataMap, "Immunity", 0);
        ds_map_add(global.characterDataMap, "Fatigue", 0);
        ds_map_add(global.characterDataMap, "Backfire_Damage", 0);
        ds_map_add(global.characterDataMap, "Sleep_Scale", 8);
        ds_map_add(global.characterDataMap, "Fatigue_Gain", 0);
        ds_map_add(global.characterDataMap, "Received_XP", 100);
        ds_map_add(global.characterDataMap, "ReputationGainGlobal", 0);
        ds_map_add(global.characterDataMap, "ReputationGainContract", 0);
        ds_map_add(global.characterDataMap, "Fire_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Shock_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Poison_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Frost_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Caustic_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Arcane_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Unholy_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Sacred_Damage_Progress", 0);
        ds_map_add(global.characterDataMap, "Psionic_Damage_Progress", 0);
        scr_achivmentStatsInit();
        ds_map_add_list(global.characterDataMap, "enemiesTransition", __dsDebuggerListCreate());
        ds_map_add_list(global.characterDataMap, "enemiesTransitionPoints", __dsDebuggerListCreate());
        ds_map_add_map(global.saveDataMap, "characterDataMap", global.characterDataMap);
    }
}
