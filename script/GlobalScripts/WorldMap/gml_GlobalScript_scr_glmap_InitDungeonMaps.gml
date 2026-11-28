function scr_glmap_InitDungeonMaps(arg0 = global.playerGridX, arg1 = global.playerGridY, arg2 = "N/A")
{
    var _dungeonType = scr_globaltile_dungeon_get("dungeon_type", arg0, arg1);
    var _currentTier = scr_globaltile_dungeon_get("dungeon_tier", arg0, arg1);
    var _isSpecial = scr_glmap_isSpecialDungeon(arg0, arg1);
    var _isPerm = scr_globaltile_dungeon_get("dungeon_tier_perm", arg0, arg1);
    scr_globaltile_dungeon_set("dungeon_secretFloor", -4, arg0, arg1);
    scr_globaltile_dungeon_set("dungeon_questFloor", "N/A", arg0, arg1);
    scr_globaltile_dungeon_set("dungeon_modificationFloor", -4, arg0, arg1);
    scr_globaltile_dungeon_delete("generatorVersion", arg0, arg1);
    scr_globaltile_dungeon_set("IsSpecial", _isSpecial, arg0, arg1);
    var _saveGraph = scr_dungeonGetSaveGraph(arg0, arg1);
    var _isCave = _dungeonType == "Cave";
    
    if (_saveGraph != -4)
        __dsDebuggerMapClear(_saveGraph);
    
    if (arg2 == "N/A")
    {
        var _contractModification = scr_globaltile_dungeon_get("contract_modification", arg0, arg1);
        
        if (_contractModification != -4)
        {
            scr_globaltile_dungeon_set("dungeon_modification", _contractModification, arg0, arg1);
            scr_globaltile_dungeon_delete("contract_modification", arg0, arg1);
        }
        else
        {
            var _chance = 0;
            
            switch (_currentTier)
            {
                case 2:
                    _chance = 10;
                    break;
                
                case 3:
                    _chance = 25;
                    break;
                
                case 4:
                    _chance = 50;
                    break;
                
                case 5:
                    _chance = 100;
                    break;
                
                default:
                    _chance = 0;
                    break;
            }
            
            if (_isSpecial)
                _chance = 100;
            
            arg2 = scr_glmap_getRandomDungeonModification(_dungeonType, _chance);
            scr_globaltile_dungeon_set("dungeon_modification", arg2, arg0, arg1);
        }
    }
    else
    {
        scr_globaltile_dungeon_set("dungeon_modification", arg2, arg0, arg1);
    }
    
    if (arg2 == "trapgate")
        scr_globaltile_dungeon_set("cageOpend", -1, arg0, arg1);
    
    scr_globaltile_dungeon_set("DungeonSeed", scr_dungeonGetClearSeed(scr_glmap_getDungeonFloorNumber(_currentTier)), arg0, arg1);
    var _mapZone = scr_globaltile_get("MapZone", arg0, arg1);
    var _maxTier = scr_globalmapGetMobTierRangeByMapZone(_mapZone, _isCave).Max;
    
    if (!_isPerm)
    {
        var _increaseTier = false;
        
        if (!_isCave)
        {
            if (_currentTier < 4 && _currentTier != _maxTier)
            {
                var _contract_complete_count = scr_globaltile_get("contract_complete_count", arg0, arg1, 0);
                var _contract_target_count = 1;
                
                if (_currentTier == 2)
                    _contract_target_count = 2;
                
                if (_currentTier == 3)
                    _contract_target_count = 3;
                
                _increaseTier = _contract_complete_count >= _contract_target_count;
            }
        }
        else if (_currentTier < 5 && _currentTier != _maxTier)
        {
            if (_maxTier > _currentTier)
                _increaseTier = true;
        }
        
        if (_increaseTier)
        {
            _currentTier++;
            var _mobTier = scr_globalmapGetMobTierRangeByDungeonTier(_currentTier);
            scr_globaltile_dungeon_set("dungeon_tier", _currentTier, arg0, arg1);
            
            if (!_isCave)
            {
                scr_globaltile_dungeon_set("dungeon_amountFloors", (_currentTier > 2) ? 2 : 1, arg0, arg1);
                scr_globaltile_delete("contract_complete_count", arg0, arg1);
            }
            
            scr_globaltile_dungeon_set("mob_lvl_min", _mobTier.Min, arg0, arg1);
            scr_globaltile_dungeon_set("mob_lvl_max", _mobTier.Max, arg0, arg1);
        }
    }
    
    if (_isCave)
        scr_dungeonRestartCave(arg0, arg1);
    
    scr_dungeonUpdateRoomCountUpdate(arg0, arg1);
}
