function achivmentTombRaider(arg0)
{
    var _state = scr_atr(arg0);
    
    if (!__is_undefined(_state))
    {
        scr_atr_set_simple(arg0, _state - 1);
        
        if (scr_atr("TombRaiderGraves") <= 0 && scr_atr("TombRaiderTombs") <= 0 && scr_atr("TombRaiderSecret") <= 0)
            scr_steam_achivment("Tomb_Raider");
    }
    else
    {
        scr_atr_set_simple(arg0, 9);
    }
}

function achivmentCounter(arg0, arg1)
{
    var _state = scr_atr(arg1);
    
    if (!__is_undefined(_state))
    {
        scr_atr_set_simple(arg1, _state - 1);
        
        if (scr_atr(arg1) <= 0)
            scr_steam_achivment(arg1);
    }
    else
    {
        scr_atr_set_simple(arg1, arg0 - 1);
    }
}

function achivmentListCheck(arg0, arg1, arg2 = true)
{
    var _list = ds_map_find_value(global.characterDataMap, arg0);
    
    if (!__is_undefined(_list))
    {
        var _index = ds_list_find_index(_list, arg1);
        
        if (_index >= 0)
            ds_list_delete(_list, _index);
        
        var _size = ds_list_size(_list);
        
        if (_size == 0 && arg2)
            scr_steam_achivment(arg0);
        else
            return _size == 0;
    }
    
    return 0;
}

function scr_achievement_FetchThis_complete(arg0 = -4, arg1 = -4)
{
    if (arg0 != -4)
    {
        if (arg1 == -4)
            arg1 = arg0 + "_find";
        
        scr_quest_set_progress(arg0, arg1, 1);
        scr_quest_set_complete(arg0);
    }
    
    achivmentCounter(5, "Fetch_This!");
}

function achivmentListCheckUnicCount(arg0, arg1, arg2)
{
    var _list = ds_map_find_value(global.characterDataMap, arg0);
    
    if (!__is_undefined(_list))
    {
        var _index = ds_list_find_index(_list, arg1);
        
        if (_index == -1)
            ds_list_add(_list, arg1);
        
        if (ds_list_size(_list) >= arg2)
            scr_steam_achivment(arg0);
    }
}

function achivmentTravellingSalesmanSolution(arg0 = "", arg1 = 0)
{
    var _location = scr_globaltile_get("Location", global.playerGridX, global.playerGridY, "N/A");
    var _is_village_complete = achivmentListCheck("Travelling_Salesman_Village", _location, false);
    var _is_commodity_complete = achivmentListCheck("Travelling_Salesman_Commodity", arg0, false);
    
    if (arg1 > 0)
    {
        var _gold = scr_atr("Travelling_Salesman_Money");
        scr_atr_set("Travelling_Salesman_Money", _gold + arg1);
    }
    
    if (_is_village_complete && _is_commodity_complete && scr_atr("Travelling_Salesman_Money") >= 5000)
        scr_steam_achivment("Travelling_Salesman");
}
