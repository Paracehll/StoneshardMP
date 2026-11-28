function scr_globalmapFractionInit()
{
    if (global.is_load_game)
    {
        global.fractionsDataMap = ds_map_find_value(global.saveDataMap, "factionsDataMap");
    }
    else
    {
        global.fractionsDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.saveDataMap, "factionsDataMap", global.fractionsDataMap);
        var _magistrateMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.fractionsDataMap, "GrandMagistrate", _magistrateMap);
        var _magistrateVillages = __dsDebuggerMapCreate();
        ds_map_add_map(_magistrateVillages, "Brynn", __dsDebuggerMapCreate());
        ds_map_add_map(_magistrateVillages, "Osbrook", __dsDebuggerMapCreate());
        ds_map_add_map(_magistrateVillages, "Mannshire", __dsDebuggerMapCreate());
        ds_map_add_map(_magistrateVillages, "Denbrie", __dsDebuggerMapCreate());
        ds_map_add_map(_magistrateMap, "villages", _magistrateVillages);
        scr_globalFraction("GrandMagistrate", "mainVillage", "Brynn");
        scr_globalFraction("GrandMagistrate", "Crime Status", 0);
        scr_globalFraction("GrandMagistrate", "Penalty", 0);
        scr_globalFraction("GrandMagistrate", "Crime_State", 0);
        var _brynn = scr_globalFractionGetVillage("Brynn", "GrandMagistrate");
        var _tawernWillowFraction = __dsDebuggerMapCreate();
        ds_map_add_map(global.fractionsDataMap, "RottenWillow", _tawernWillowFraction);
        var _tawernWillowVillages = __dsDebuggerMapCreate();
        ds_map_add_map(_tawernWillowVillages, "RottenWillow", __dsDebuggerMapCreate());
        ds_map_add_map(_tawernWillowFraction, "villages", _tawernWillowVillages);
        scr_globalFraction("RottenWillow", "mainVillage", "RottenWillow");
        scr_globalFraction("RottenWillow", "Crime Status", 0);
        scr_globalFraction("RottenWillow", "Penalty", 0);
        scr_globalFraction("RottenWillow", "Crime_State", 0);
        _tawernWillowFraction = __dsDebuggerMapCreate();
        ds_map_add_map(global.fractionsDataMap, "OakenBrewery", _tawernWillowFraction);
        _tawernWillowVillages = __dsDebuggerMapCreate();
        ds_map_add_map(_tawernWillowVillages, "OsbrookBrewery", __dsDebuggerMapCreate());
        ds_map_add_map(_tawernWillowFraction, "villages", _tawernWillowVillages);
        scr_globalFraction("OakenBrewery", "mainVillage", "OsbrookBrewery");
        scr_globalFraction("OakenBrewery", "Crime Status", 0);
        scr_globalFraction("OakenBrewery", "Penalty", 0);
        scr_globalFraction("OakenBrewery", "Crime_State", 0);
    }
}

function scr_addReputationAllVillages(arg0, arg1, arg2 = 6000, arg3 = 0, arg4, arg5 = false)
{
    var _fractionVillageMap = scr_globalFraction(arg0, "villages");
    var _fractionVillageMapSize = ds_map_size(_fractionVillageMap);
    var _mainVillage = scr_globalFraction(arg0, "mainVillage");
    var _key = ds_map_find_first(_fractionVillageMap);
    var _array_village_coordinate = [];
    
    for (var i = 0; i < _fractionVillageMapSize; i++)
    {
        var _x = scr_globalFractionGetVillage(_key, arg0, "x");
        var _y = scr_globalFractionGetVillage(_key, arg0, "y");
        var _village_index = scr_globaltile_get("village_index", _x, _y);
        
        if (_village_index != arg4)
        {
            if (arg5 && _mainVillage == _key)
            {
                _key = ds_map_find_next(_fractionVillageMap, _key);
                continue;
            }
            else
            {
                scr_globaltile_reputation_update(arg1, _x, _y, arg3, arg2);
                array_push(_array_village_coordinate, _x, _y);
            }
        }
        
        _key = ds_map_find_next(_fractionVillageMap, _key);
    }
    
    return _array_village_coordinate;
}

function scr_globalFractionSetCrime(arg0, arg1, arg2, arg3, arg4 = undefined)
{
    if (__is_undefined(arg2))
        arg2 = 0;
    
    if (scr_globaltile_get("Owner", global.playerGridX, global.playerGridY, "N/A") == "N/A")
        return false;
    
    var _owner = scr_glmap_getOwnerLocation();
    var _x = _owner.x;
    var _y = _owner.y;
    
    if (!scr_globaltile_get("has_crime", _x, _y))
        return false;
    
    arg2 = scr_globaltile_reputation_calc(arg2);
    scr_globaltile_reputation_update(arg2, _x, _y);
    var _other_reputation_add = math_round(arg2 * 0.2);
    var _array_village_coordinate = scr_addReputationAllVillages(arg0, _other_reputation_add, 6000, 0, scr_globaltile_get("village_index", _x, _y));
    var _array_village_coordinate_length = array_length(_array_village_coordinate);
    
    if (!__is_undefined(arg4))
    {
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate(arg4, arg2), _x, _y);
        
        for (var i = 0; i < _array_village_coordinate_length; i += 2)
            scr_globaltile_reputation_log(scr_settlementReputationLogCreate(arg4, _other_reputation_add), _array_village_coordinate[i], _array_village_coordinate[i + 1]);
    }
    
    scr_globalFraction(arg0, "Crime Status", clamp(arg1, 0, 40));
    scr_globalFraction(arg0, "Penalty", scr_globalFraction(arg0, "Penalty") + arg3);
    
    if (arg1 == 0)
    {
        scr_globalFraction(arg0, "Penalty", 0);
        scr_globalFraction(arg0, "Attack_Count", 0);
        scr_globalFraction(arg0, "Crime_State", 0);
        
        with (o_db_crime)
            instance_destroy();
    }
    else
    {
        scr_characterStatsUpdateAdd("crimesCommited", 1);
        var _timestamp = scr_timeGetTimestamp();
        scr_globalFraction(arg0, "Crime_Timestamp", _timestamp);
        var _state = scr_globalFraction(arg0, "Crime_State");
        
        if (_state == 0)
            scr_globalFraction(arg0, "Crime_State", 1);
        
        var _jail = scr_is_jail();
        
        if (arg4 != "gravedigging" && ((arg4 == "murder" || arg4 == "escape") || arg4 == "resistance" || _jail == -4))
            scr_globalFraction(arg0, "Crime_State", 2);
        
        _state = scr_globalFraction(arg0, "Crime_State");
        var _current_faction = scr_globaltile_get("Fraction", _x, _y);
        
        if (arg0 == _current_faction)
        {
            if (!instance_exists(o_db_crime_wanted) && !instance_exists(o_db_crime_dead_or_alive) && _state < 2)
            {
                scr_effect_create(2138, 1);
            }
            else if (!instance_exists(o_db_crime_dead_or_alive) && _state == 2)
            {
                with (o_db_crime_wanted)
                    instance_destroy();
                
                scr_effect_create(2462, 1);
                
                if (_jail == -4)
                {
                    with (o_NPC)
                        scr_npc_transition_to_enemy();
                }
            }
            else
            {
                with (o_db_crime)
                    event_user(4);
            }
        }
    }
}

function jailSetCoords(arg0)
{
    switch (arg0)
    {
        case "r_villagehalljail":
            var _settlement = scr_glmap_getLocation("Osbrook");
            global.playerGridX = _settlement.x;
            global.playerGridY = _settlement.y;
            break;
        
        case "r_mannshirecastle00floor":
            var _settlement = scr_glmap_getLocation("Mannshire");
            global.playerGridX = _settlement.x;
            global.playerGridY = _settlement.y;
            break;
        
        case "r_BrynnJail":
            var _settlement = scr_glmap_getLocation("Brynn");
            global.playerGridX = _settlement.x + 1;
            global.playerGridY = _settlement.y;
            break;
        
        case "r_Denbrie_ChurchJail":
            var _settlement = scr_glmap_getLocation("Denbrie");
            global.playerGridX = _settlement.x;
            global.playerGridY = _settlement.y;
            break;
    }
}
