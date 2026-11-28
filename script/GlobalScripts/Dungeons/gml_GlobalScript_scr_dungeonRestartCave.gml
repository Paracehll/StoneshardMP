function scr_dungeonRestartCave(arg0, arg1)
{
    var _tier = scr_globaltile_dungeon_get("dungeon_tier", arg0, arg1);
    var _mapZone = scr_globaltile_get("MapZone", arg0, arg1);
    var _minTier = scr_globalmapGetMobTierRangeByMapZone(_mapZone, true).Min;
    _tier = (_tier < _minTier) ? _minTier : _tier;
    var _class = scr_dungeonChoiceDungeonClass(arg0, arg1, _tier);
    var _location = scr_globaltile_get("Location", arg0, arg1);
    var _tileBiome = scr_globaltile_get("Biome", arg0, arg1, "N/A");
    var _faction = "Any";
    
    if (_tier == 1 && (_class != "CaveBandits" && _class != "MineBandits"))
        _tier = 2;
    
    switch (_class)
    {
        case "MineBandits":
        case "CaveBandits":
            _faction = object_get_name(o_Bandit);
            break;
        
        case "Owergrown":
        case "MineAbandoned":
            _faction = object_get_name(o_Rockeater_parent);
            break;
        
        case "Spiders":
            _faction = object_get_name(o_Insectoid);
            break;
        
        case "Cavern":
            var _factionArray = [object_get_name(o_wolf)];
            
            if (_tier > 4)
            {
                array_delete(_factionArray, 0, 1);
                array_push(_factionArray, object_get_name(o_bear), object_get_name(o_small_troll));
                
                if (_tileBiome == "Steppe")
                    array_push(_factionArray, object_get_name(o_gulon));
            }
            
            _faction = _factionArray[irandom(array_length(_factionArray) - 1)];
            break;
    }
    
    if (variable_global_exists("debugCaveParam") && global.debugCaveParam != -4 && arg0 == global.debugCaveParam[0] && arg1 == global.debugCaveParam[1])
    {
        _tier = global.debugCaveParam[2];
        _class = global.debugCaveParam[3];
        _faction = global.debugCaveParam[4];
        global.debugCaveParam = -4;
    }
    
    scr_globaltile_dungeon_set("dungeon_tier", _tier, arg0, arg1);
    scr_globaltile_set("Class", _class, arg0, arg1);
    scr_globaltile_dungeon_set("IsSpecial", true, arg0, arg1);
    scr_globaltile_dungeon_set("dungeon_faction", _faction, arg0, arg1);
    scr_globaltile_location_replace("Dungeon", "Cave", _class, _location, arg0, arg1);
}
