function scr_globaltile_situation_begin(arg0, arg1, arg2, arg3)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _situationKey = ds_map_find_value(arg1, "key");
    __show_debug_message("[SETTLEMENT SITUATION] Begin " + _situationKey + " on " + scr_globaltile_get("Location", arg2, arg3, "N/A") + " [" + string(arg2) + ", " + string(arg3) + "]");
    scr_settlementRestock(scr_globaltile_get("Location", arg2, arg3, "N/A"), true, true, false);
    
    switch (_situationKey)
    {
        case "fair":
            scr_settlementSituationTimerSet(arg1, 7);
            break;
        
        case "fleaMarket":
            scr_settlementSituationTimerSet(arg1, 7);
            break;
        
        case "bloom":
            scr_settlementSituationTimerSet(arg1, 7);
            var _ownerLocationsArray = scr_glmap_getLocationByOwner(scr_globaltile_get("Owner", arg2, arg3, "N/A"));
            var _ownerLocationsArrayLength = array_length(_ownerLocationsArray);
            
            for (var _i = 0; _i < _ownerLocationsArrayLength; _i += 2)
            {
                var _ownerLocationX = _ownerLocationsArray[_i];
                var _ownerLocationY = _ownerLocationsArray[_i + 1];
                
                if (_ownerLocationX == global.playerGridX && _ownerLocationY == global.playerGridY)
                    continue;
                
                scr_locationTriggerRespawnGrow(_ownerLocationX, _ownerLocationY);
            }
            
            break;
        
        case "rut":
            scr_settlementSituationTimerSet(arg1, 7);
            var _ownerLocationsArray = array_concat(scr_glmap_getLocationBySubType("Monster"), scr_glmap_getLocationBySubType("Animal"));
            var _ownerLocationsArrayLength = array_length(_ownerLocationsArray);
            
            for (var _i = 0; _i < _ownerLocationsArrayLength; _i++)
            {
                var _ownerLocationData = _ownerLocationsArray[_i];
                var _ownerLocationX = _ownerLocationData.x;
                var _ownerLocationY = _ownerLocationData.y;
                
                if (_ownerLocationX == global.playerGridX && _ownerLocationY == global.playerGridY)
                    continue;
                
                var _locationTag = scr_locationGenerateTag(_ownerLocationX, _ownerLocationY);
                var _presetName = scr_globaltile_get("Preset", _ownerLocationX, _ownerLocationY, "N/A");
                scr_locationPresetFlagSet(_locationTag, _presetName, 1);
                scr_locationPresetFlagSet(_locationTag, _presetName, 4);
                scr_locationPresetFlagSet(_locationTag, _presetName, 16);
                scr_locationPresetFlagSet(_locationTag, _presetName, 256);
                scr_globaltile_set("presetSeed", -2, _ownerLocationX, _ownerLocationY);
            }
            
            break;
        
        case "competition":
            scr_settlementSituationTimerSet(arg1, 7);
            var _dungeonsArray = scr_glmap_getLocationByType("Dungeon");
            var _dungeonsArrayLength = array_length(_dungeonsArray);
            var _tileOwner = scr_globaltile_get("Owner", arg2, arg3, "N/A");
            var _contactArray = [];
            
            for (var _i = 0; _i < _dungeonsArrayLength; _i++)
            {
                var _dungeonData = _dungeonsArray[_i];
                var _dungeonX = _dungeonData.x;
                var _dungeonY = _dungeonData.y;
                
                if (_dungeonX == global.playerGridX && _dungeonY == global.playerGridY)
                    continue;
                
                var _dungeonOwner = scr_globaltile_get("Owner", _dungeonX, _dungeonY, "N/A");
                var _dungeonSubtype = scr_globaltile_get("Subtype", _dungeonX, _dungeonY, "N/A");
                
                if (_dungeonOwner == _tileOwner && (_dungeonSubtype == "Catacombs" || _dungeonSubtype == "Crypt" || _dungeonSubtype == "Bastion"))
                {
                    var _contactIndex = scr_globaltile_dungeon_get("contract_map", _dungeonX, _dungeonY, -4);
                    
                    if (_contactIndex != -4 && scr_globaltile_dungeon_get("dungeon_tier", _dungeonX, _dungeonY, 1) > 1)
                    {
                        if (scr_globaltile_dungeon_get("dungeon_modification", _dungeonX, _dungeonY, "N/A") == "N/A")
                        {
                            if (!scr_locationRoomHasSaveData(scr_locationGenerateTag(_dungeonX, _dungeonY), scr_locationRoomGenerateTagDungeon(1)))
                                scr_globaltile_dungeon_set("dungeon_modification", scr_glmap_getRandomDungeonModification(_dungeonSubtype), _dungeonX, _dungeonY);
                        }
                        
                        array_push(_contactArray, _contactIndex);
                    }
                }
            }
            
            var _contactArrayLength = array_length(_contactArray);
            var _contractIsDelete = false;
            var _contactDeadlineMod = scr_settlementSituationGetModifier(_situationKey, "Contract_Deadline") / 100;
            _contactArray = array_shuffle(_contactArray);
            
            for (var i = 0; i < _contactArrayLength; i++)
            {
                var _contractMap = scr_contract_get_map(_contactArray[i]);
                
                if (_contractMap)
                {
                    var _contractIsTaken = ds_map_find_value(_contractMap, "isTaken");
                    
                    if (!_contractIsDelete)
                    {
                        if (_contactArrayLength == 3 && !_contractIsTaken)
                        {
                            _contractIsDelete = true;
                            
                            with (o_time_controller)
                                scr_contract_delete(_contractMap, false, true, true, true, false, true);
                            
                            continue;
                        }
                    }
                    
                    if (!_contractIsTaken)
                    {
                        var _contractDeadlineBase = scr_real(scr_contract_get_info(_contractMap, "Contract_Deadline", true));
                        
                        if (!__is_undefined(_contractDeadlineBase) && !__is_undefined(_contactDeadlineMod))
                        {
                            var _contactDeadline = max(1, _contractDeadlineBase * 24 * (1 + _contactDeadlineMod));
                            ds_map_replace(_contractMap, "Contract_Deadline", math_round(_contactDeadline));
                        }
                    }
                }
            }
            
            break;
        
        case "pilgrimage":
            scr_settlementSituationTimerSet(arg1, 7);
            break;
        
        case "occultConsilium":
            scr_settlementSituationTimerSet(arg1, 7);
            
            if (scr_quest_get_complete("questManticore") && scr_dialogue_complete("__flag_venemistsituation_flag"))
                scr_dialogue_complete("__flag_venemistsituation_flag", false);
            
            break;
        
        case "reinforcements":
            scr_settlementSituationTimerSet(arg1, 7);
            break;
        
        case "gathering":
            scr_settlementSituationTimerSet(arg1, 7);
            break;
        
        case "dangerousRoads":
            scr_settlementSituationEconomicTiersSet(arg1, 30, ["delayedSupplies", "disruptedLogistics", "shortage"]);
            break;
        
        case "pest":
            scr_settlementSituationEconomicTiersSet(arg1, 30, ["delayedSupplies", "disruptedLogistics", "shortage"]);
            break;
        
        case "nightmares":
            scr_settlementSituationEconomicTiersSet(arg1, 30, ["delayedSupplies", "disruptedLogistics", "shortage"]);
            break;
        
        case "delayedSupplies":
            break;
        
        case "disruptedLogistics":
            break;
        
        case "shortage":
            break;
    }
}
