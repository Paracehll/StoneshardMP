function scr_caravanFollowerPerkForayStart()
{
    var _distance = scr_caravanFollowerPerkForayGetNearestTileDistance();
    var _price = scr_caravanFollowerPerkForayGetPrice();
    scr_dialogue_take_money(_price);
    scr_caravanFollowerPerksSetValue("Foray", "exploring_time", _distance);
    scr_caravanFollowerPerksSetValue("Foray", "is_activated", true);
}

function scr_caravanFollowerPerkForayCheckCanStart()
{
    if (scr_caravanFollowerPerksGetValue("Foray", "is_activated") || scr_caravanFollowerPerksGetValue("Foray", "perk_kd") > 0 || scr_caravanFollowerEventLeifGambleCheckActive())
        return false;
    
    var _price = scr_caravanFollowerPerkForayGetPrice();
    scr_dialogue_variable_set("ForayPrice", _price);
    scr_dialogue_set_text_variable("perkForay01", "price", _price);
    scr_dialogue_set_text_variable("perkForayA_pc", "price", _price);
    return true;
}

function scr_caravanFollowerPerkForayIsActive()
{
    if (scr_caravanFollowerPerksGetValue("Foray", "is_activated") || scr_caravanFollowerPerksGetValue("Foray", "exploring_time") > 0)
        return true;
    
    return false;
}

function scr_caravanFollowerPerkForayGetPrice()
{
    var _distance = scr_caravanFollowerPerkForayGetNearestTileDistance();
    var _base_price = 100 + round(25 * _distance);
    var _price = scr_caravanFollowerPerksGetPrice(_base_price, "o_npc_leif_caravan");
    return _price;
}

function scr_caravanFollowerPerkForayGetNearestTileDistance()
{
    var _villageArray = scr_glmap_getLocationByType("Settlement");
    var _villageArrayLength = array_length(_villageArray);
    var _distance_array = [];
    
    for (var _i = 0; _i < _villageArrayLength; _i++)
    {
        var _villageData = _villageArray[_i];
        var _villageX = _villageData.x;
        var _villageY = _villageData.y;
        var _distance = scr_tile_distance_xy(global.playerGridX, global.playerGridY, _villageX, _villageY, true);
        array_push(_distance_array, _distance);
    }
    
    array_sort(_distance_array, true);
    return _distance_array[0];
}

function scr_caravanFollowerPerkForayEnd()
{
    scr_caravanFollowerPerksSetValue("Foray", "is_activated", false);
    scr_characterStatsUpdateAdd("forayLeif", 1);
    var _stack = irandom_range(25, 25 + (2 * scr_atr("LVL")));
    scr_caravan_stash_add_new_item(6445, _stack);
    var _boost_duration = 4320;
    var _timestamp = scr_timeGetTimestamp() + _boost_duration;
    scr_caravanFollowerPerksSetValue("Foray", "trade_boosts_until", _timestamp);
    scr_caravanFollowerPerksSetValue("Foray", "perk_kd", 3);
}

function scr_caravanFollowerPerkForayApplyNPCTradeBoosts(arg0, arg1)
{
    var _boost_until = scr_caravanFollowerPerksGetValue("Foray", "trade_boosts_until");
    
    if (is_numeric(_boost_until) && _boost_until > scr_timeGetTimestamp())
    {
        if (arg0)
            scr_npc_stock_size_init(++Stock_Size);
        
        if (arg1)
        {
            Selling_Prices -= 0.1;
            Repair_Prices_Base -= 0.1;
        }
    }
}
