function scr_savegame(arg0, arg1)
{
    with (o_player)
    {
        scr_save_item(global.inventoryDataList, o_inventory.id, false, false);
        ds_map_replace(global.characterDataMap, "localX", x);
        ds_map_replace(global.characterDataMap, "localY", y);
        ds_map_replace(global.characterDataMap, "image_xscale", image_xscale);
        ds_map_replace(global.characterDataMap, "groundLevel", global.floor_counter);
        ds_map_replace(global.characterDataMap, "checkpointLocation", arg0);
        ds_map_replace(global.characterDataMap, "isDuplicatedtLocation", instance_exists(o_biome_generation_controller));
        ds_map_replace(global.characterDataMap, "playerGridX", global.playerGridX);
        ds_map_replace(global.characterDataMap, "playerGridY", global.playerGridY);
        ds_map_replace(global.characterDataMap, "HP", HP);
        ds_map_replace(global.characterDataMap, "MP", MP);
        ds_map_replace(global.characterDataMap, "statsTimeLevel", global.timeLevel);
        ds_map_replace(global.characterDataMap, "Block_RecoveryStatus", Block_RecoveryStatus);
        ds_map_replace(global.characterDataMap, "Fire_Damage_Progress", Fire_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Shock_Damage_Progress", Shock_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Poison_Damage_Progress", Poison_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Frost_Damage_Progress", Frost_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Caustic_Damage_Progress", Caustic_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Arcane_Damage_Progress", Arcane_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Unholy_Damage_Progress", Unholy_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Sacred_Damage_Progress", Sacred_Damage_Progress);
        ds_map_replace(global.characterDataMap, "Psionic_Damage_Progress", Psionic_Damage_Progress);
        
        if (0 || global.playerGridX == -4)
        {
            ds_map_set(global.gameDataMap, "dungeonSeed", global.dungeonSeed);
            ds_map_set(global.gameDataMap, "currentDungeonVersion", global.generatorVersionPrologue);
        }
        else
        {
            scr_globalmapFogSave();
            scr_globalmapPaperSave();
        }
        
        var _tab_size = ds_list_size(o_skill_fast_panel.skills);
        
        for (var i = 0; i < _tab_size; i++)
        {
            var _list = ds_list_find_value(o_skill_fast_panel.skills, i);
            var _list_size = ds_list_size(_list);
            
            for (var j = 0; j < _list_size; j++)
            {
                var skill_index = ds_list_find_value(_list, j);
                
                if (skill_index != -4)
                    ds_list_set(_list, j, object_get_name(skill_index));
            }
        }
        
        __dsDebuggerListClear(global.skillsAllDataList);
        
        with (o_skill_ico)
        {
            if (!is_enemy_skill)
            {
                var _kd = 0;
                
                if (!passive)
                {
                    var _map = ds_map_find_value(map_skills, skill);
                    _kd = ds_map_find_value(_map, "KD");
                }
                
                ds_list_add(global.skillsAllDataList, object_get_name(object_index), is_open, _kd, is_lock, save_counter);
            }
        }
        
        saveSelfBuffs(ds_map_find_value(global.characterDataMap, "buffs"));
        scr_slotUpdate(arg1);
        
        with (o_skill_fast_panel)
        {
            _tab_size = ds_list_size(skills);
            
            for (var i = 0; i < _tab_size; i++)
            {
                var _list = ds_list_find_value(skills, i);
                var _list_size = ds_list_size(_list);
                
                for (var j = 0; j < _list_size; j++)
                {
                    var skill_index = ds_list_find_value(_list, j);
                    
                    if (skill_index != -4)
                        ds_list_set(_list, j, __asset_get_index(skill_index));
                }
            }
        }
    }
}
