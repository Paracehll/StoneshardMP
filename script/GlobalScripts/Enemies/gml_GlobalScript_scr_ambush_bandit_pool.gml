function scr_ambush_bandit_pool()
{
    var _tier = scr_globaltile_generation_get("spawnTier", global.playerGridX, global.playerGridY, 1);
    var _mobData = scr_surfaceSpawnsGroup("Hostile", _tier, "Any", "Brigand");
    var _slotList = ds_map_find_value(_mobData, "enemiesList");
    var _slotArray = ds_list_find_value(_slotList, 0);
    var _spawnedMobString = ds_list_find_value(_slotArray, irandom(ds_list_size(_slotArray) - 1));
    var _argMob = scr_FindMobByTag(_spawnedMobString, "Brigand", _tier);
    return _argMob;
}

function get_mob_by_context()
{
    var _mob = 3894;
    var _direct = false;
    var _faction, _tier;
    
    if (global.floor_counter > 0)
    {
        _tier = scr_globaldungeonTierGet();
        _faction = scr_globaltile_dungeon_get("dungeon_faction");
        
        switch (_faction)
        {
            case "o_Undead":
                _faction = "Undead";
                break;
            
            case "o_vamp":
                _faction = "Vampire";
                break;
            
            case "o_Bandit":
                _faction = "Brigand";
                break;
            
            case "o_Rockeater_parent":
                _faction = "Hive";
                break;
            
            case "o_Insectoid":
                _mob = choose(1578, 3406, 2753);
                _direct = true;
                break;
            
            case "o_wolf":
                _mob = 3952;
                _direct = true;
                break;
            
            case "o_bear":
                _mob = 3960;
                _direct = true;
                break;
            
            case "o_gulon":
                _mob = 29;
                _direct = true;
                break;
            
            case "o_small_troll":
                _mob = 3606;
                _direct = true;
                break;
        }
        
        if (0 || global.playerGridX == -4)
            _faction = "Vampire";
    }
    else
    {
        _tier = scr_globaltile_generation_get("spawnTier", global.playerGridX, global.playerGridY, 1);
        _faction = choose("Brigand", "Beast");
    }
    
    if (!_direct)
        _mob = scr_FindMobByTag("Any", _faction, _tier, "", "Any", false, "Melee");
    
    return _mob;
}
