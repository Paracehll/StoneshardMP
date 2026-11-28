event_inherited();
var _gridX = -1;
var _gridY = -1;

with (owner)
{
    _gridX = gridX;
    _gridY = gridY;
}

if (_gridX == -1 || _gridY == -1)
{
    array_push(dataTextArray, "N/A");
}
else
{
    array_push(dataTextArray, ["Position", "[" + string(scr_globaltile_get("x", _gridX, _gridY)) + ", " + string(scr_globaltile_get("y", _gridX, _gridY)) + "]", "Type", scr_globaltile_get("Type", _gridX, _gridY), "Subtype", scr_globaltile_get("Subtype", _gridX, _gridY), "Class", scr_globaltile_get("Class", _gridX, _gridY), "Location", scr_globaltile_get("Location", _gridX, _gridY), "Owner", scr_globaltile_get("Owner", _gridX, _gridY, "N/A"), "Room", scr_globaltile_get("room_type", _gridX, _gridY), "Preset: ", scr_globaltile_get("Preset", _gridX, _gridY), "Seed", string(scr_globaltile_seed_get("seed", _gridX, _gridY)), "Trade_Seed", string(scr_globaltile_seed_get("Trade_Seed", _gridX, _gridY))]);
    var _decoration = scr_globaltile_get("Decoration", _gridX, _gridY);
    
    if (_decoration != "N/A")
        array_push(dataTextArray, ["Decoration type", scr_globaltile_get("DecorationType", _gridX, _gridY), "Decoration preset", _decoration]);
    
    var _iterableArray = ["baseRespawn", scr_locationGetTimeRespawnBase, "growRespawn", scr_locationGetTimeRespawnGrow, "containersCrimeRespawn", scr_locationGetTimeRespawnContainersCrime];
    var _iterableArrayLength = array_length(_iterableArray);
    var _array = ["Respawn", ""];
    
    for (var _i = 0; _i < _iterableArrayLength; _i += 2)
    {
        var _respawnKey = _iterableArray[_i];
        var _respawnTimeScript = _iterableArray[_i + 1];
        var _respawnTimestamp = scr_globaltile_timestamp_get(_respawnKey, _gridX, _gridY);
        var _respawnTime = script_execute(_respawnTimeScript, _gridX, _gridY);
        var _respawnTimePassed = -1;
        var _respawnReady = true;
        
        if (_respawnTimestamp != -1)
        {
            _respawnTimePassed = scr_timeGetPassed(_respawnTimestamp, 2);
            _respawnReady = _respawnTimePassed >= _respawnTime;
        }
        
        array_push(_array, _respawnKey, string(_respawnTimePassed) + "/" + string(_respawnTime) + " hour(s) (" + string(_respawnReady) + ")");
    }
    
    array_push(dataTextArray, _array);
    var _mapzone = scr_globaltile_get("MapZone", _gridX, _gridY);
    array_push(dataTextArray, ["Class", scr_globaltile_get("Class", _gridX, _gridY), "Savezone", scr_globaltile_get("Savezone", _gridX, _gridY), "Biome", scr_globaltile_get("Biome", _gridX, _gridY), "Forest", string(scr_globaltile_get("Forest", _gridX, _gridY)), "Mount direction", scr_globaltile_get("MountDirection", _gridX, _gridY, "N/A"), "Road data: ", string(scr_globaltile_get("Road", _gridX, _gridY)), "Water data: ", string(scr_globaltile_get("Water", _gridX, _gridY))]);
    var _ownerLocation = scr_glmap_getOwnerLocation(_gridX, _gridY);
    var _modifiersMap = scr_globaltile_get("modifiersMap", _ownerLocation.x, _ownerLocation.y, -1, global.globaltile_lookup_temp);
    
    if (_modifiersMap != -1)
    {
        var _modifiersKeysArray = ds_map_keys_to_array(_modifiersMap);
        var _modifiersKeysArrayLength = array_length(_modifiersKeysArray);
        
        if (_modifiersKeysArrayLength)
        {
            _array = ["Modifiers", ""];
            
            for (var _i = 0; _i < _modifiersKeysArrayLength; _i++)
            {
                var _key = _modifiersKeysArray[_i];
                array_push(_array, _key, string(ds_map_find_value(_modifiersMap, _key)));
            }
            
            array_push(dataTextArray, _array);
        }
    }
    
    var _spawnerSettingsMap = scr_globaltile_get("SpawnerSettings", _gridX, _gridY);
    var _mapZone;
    
    if (_spawnerSettingsMap != -4)
    {
        var _spawnerSettingsKeysArray = ds_map_keys_to_array(_spawnerSettingsMap);
        var _spawnerSettingsKeysArrayLength = array_length(_spawnerSettingsKeysArray);
        _array = [];
        
        for (var _i = 0; _i < _spawnerSettingsKeysArrayLength; _i++)
        {
            var _key = _spawnerSettingsKeysArray[_i];
            
            if (_key == "LevelRange")
            {
                _mapZone = scr_globaltile_get("MapZone", _gridX, _gridY);
                var _tierRange = scr_globalmapGetMobTierRangeByMapZone(_mapZone);
                array_push(_array, "TierRange", string(_tierRange));
            }
            else if (_key != "NpcSpawnChance")
            {
                array_push(_array, _key, string(ds_map_find_value(_spawnerSettingsMap, _key)));
            }
        }
        
        array_push(dataTextArray, _array);
        var _enemiesSpawnChancesMap = ds_map_find_value(_spawnerSettingsMap, "NpcSpawnChance");
        var _enemiesSpawnChancesKeysArray = ds_map_keys_to_array(_enemiesSpawnChancesMap);
        var _enemiesSpawnChancesKeysArrayLength = array_length(_enemiesSpawnChancesKeysArray);
        
        if (_enemiesSpawnChancesKeysArrayLength > 0)
        {
            var _chancesTextArray = [];
            var _chancesTextArrayLength = 0;
            
            for (var _i = 0; _i < _enemiesSpawnChancesKeysArrayLength; _i++)
            {
                var _key = _enemiesSpawnChancesKeysArray[_i];
                var _value = ds_map_find_value(_enemiesSpawnChancesMap, _key);
                
                if (_value != 1)
                    array_push(_chancesTextArray, _key, string(_value));
            }
            
            _chancesTextArrayLength = array_length(_chancesTextArray);
            
            if (_chancesTextArrayLength > 0)
            {
                array_insert(_chancesTextArray, 0, "Enemies spawn koefs (default is 1):", "");
                array_push(dataTextArray, _chancesTextArray);
            }
        }
    }
    
    var _tileType = scr_globaltile_get("Type", _gridX, _gridY);
    
    switch (_tileType)
    {
        case "Settlement":
            _array = ["Settlement:", ""];
            array_push(_array, "Faction", scr_globaltile_get("Fraction", _gridX, _gridY, "N/A"), "Reputation", string(scr_globaltile_get("reputation", _gridX, _gridY, -1)), "NPC state", scr_globaltile_get("NPCPanicState", _gridX, _gridY, "N/A"), "Contract_Current_Count", scr_globaltile_get("Contract_Current_Count", _gridX, _gridY, "N/A"));
            var _linkedDungeonsList = scr_globaltile_get("linked_dungeons", _gridX, _gridY);
            
            if (_linkedDungeonsList != -4)
            {
                var _linkedDungeonsListSize = ds_list_size(_linkedDungeonsList);
                
                if (_linkedDungeonsListSize > 0)
                {
                    var _linkedDungeonsText = "";
                    
                    for (var _i = 0; _i < _linkedDungeonsListSize; _i++)
                    {
                        if (_i > 0)
                            _linkedDungeonsText += ", ";
                        
                        var _positionsArray = string_split_custom(ds_list_find_value(_linkedDungeonsList, _i), "_");
                        _linkedDungeonsText += ("[" + _positionsArray[0] + ", " + _positionsArray[1] + "]");
                    }
                    
                    array_push(_array, "Linked dungeons", _linkedDungeonsText);
                }
            }
            
            array_push(dataTextArray, _array);
            break;
        
        case "Dungeon":
            var _subtype = scr_globaltile_get("Subtype", _gridX, _gridY);
            
            if (_subtype == "Cave")
                array_push(_array, "Cave info", "", "MapZone", _mapzone, "MinCaveTier", scr_globalmapGetMobTierRangeByMapZone(_mapZone, true).Min, "Tier", scr_globaltile_dungeon_get("dungeon_tier", _gridX, _gridY, "N/A"), "Dungeon class", scr_globaltile_get("Class", _gridX, _gridY), "Dungeon faction", scr_globaltile_dungeon_get("dungeon_faction", _gridX, _gridY, "N/A"));
            
            _array = ["Dungeon:", ""];
            var _contract = scr_globaltile_dungeon_get("contract_map", _gridX, _gridY);
            var _contractID = "-1";
            
            if (_contract != -4)
                _contractID = string(scr_contract_get(_contract, "contract_id"));
            
            array_push(_array, "ID", scr_globaltile_dungeon_get("id", _gridX, _gridY, "N/A"), "Dungeon Tier", scr_globaltile_dungeon_get("dungeon_tier", _gridX, _gridY, "N/A"), "dungeon_reset", scr_globaltile_dungeon_get("dungeon_reset", _gridX, _gridY, "N/A"), "Contract ID", _contractID, "Type", scr_globaltile_dungeon_get("dungeon_type", _gridX, _gridY, "N/A"), "Danger", scr_globaltile_dungeon_get("dungeon_danger", _gridX, _gridY, "N/A"), "Size", string(scr_globaltile_dungeon_get("dungeon_size", _gridX, _gridY, 0)), "Floors", string(scr_globaltile_dungeon_get("dungeon_amountFloors", _gridX, _gridY, -1)), "Secret floor", string(scr_globaltile_dungeon_get("dungeon_secretFloor", _gridX, _gridY, -1)), "Boss", scr_globaltile_dungeon_get("Boss_Type", _gridX, _gridY, "N/A") + "(" + string(scr_globaltile_dungeon_get("boss_alive", _gridX, _gridY, 0)) + ")", "Enemies lvl", string(scr_globaltile_dungeon_get("mob_lvl_min", _gridX, _gridY, 0)) + "-" + string(scr_globaltile_dungeon_get("mob_lvl_max", _gridX, _gridY, 0)), "Modification", scr_globaltile_dungeon_get("dungeon_modification", _gridX, _gridY, "N/A"));
            
            if (scr_globaltile_dungeon_get("Boss_Name_Compound", _gridX, _gridY) != -4)
                array_insert(_array, array_length(_array) - 4, "Boss Name", scr_dungeon_get_boss_name(_gridX, _gridY));
            
            array_push(dataTextArray, _array);
            break;
    }
}

dataTextArrayLength = array_length(dataTextArray);

for (var _i = 0; _i < dataTextArrayLength; _i++)
{
    var _textPartArray = dataTextArray[_i];
    var _textPartArrayLength = array_length(_textPartArray);
    
    for (var _j = 0; _j < _textPartArrayLength; _j += 2)
    {
        var _textLeftWidth = scr_stringGetWidth(_textPartArray[_j], global.f_dmg, textScale);
        var _textRightWidth = scr_stringGetWidth(_textPartArray[_j + 1], global.f_dmg, textScale);
        
        if (_textLeftWidth > 0 && _textRightWidth > 0)
            contentWidth = max(contentWidth, _textLeftWidth + spaceBetweenParts + _textRightWidth);
    }
}

for (var _i = 0; _i < dataTextArrayLength; _i++)
{
    var _textPartArray = dataTextArray[_i];
    var _textPartArrayLength = array_length(_textPartArray);
    
    if (_i > 0)
        contentHeight += fontDmgHeight;
    
    for (var _j = 0; _j < _textPartArrayLength; _j += 2)
    {
        var _textLeftWidth = scr_stringGetWidth(_textPartArray[_j], global.f_dmg, textScale);
        var _textRightWidth = scr_stringGetWidth(_textPartArray[_j + 1], global.f_dmg, textScale);
        
        if (_textLeftWidth > 0 && _textRightWidth > 0)
            contentHeight += fontDmgHeight;
        else
            contentHeight += scr_stringGetHeightExt(_textPartArray[_j], contentWidth, global.f_dmg, textScale);
    }
}
