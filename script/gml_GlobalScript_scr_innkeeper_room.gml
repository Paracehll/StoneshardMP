function scr_innkeeper_room()
{
    if (!scr_globaltile_get("boarHeadReturned"))
        return 0;
    else
        return 1;
}

function scr_innkeeper_room_accept()
{
    var _price_array = scr_innkeeper_get_bed_price(other.number);
    room_price_array = _price_array;
    var _price = _price_array[0];
    return o_player.gold >= _price;
}

function scr_innkeeper_pay_for_bed()
{
    var _price_array = o_dialogue.room_price_array;
    var _price = _price_array[0];
    var _days = _price_array[1];
    
    if (_price <= o_player.gold)
    {
        scr_gold_write_off(_price, -4, false);
        scr_characterGoldSpend("spentRent", _price);
        var _rent = scr_globaltile_get("rentRoomDays");
        var _daysPassed = scr_timeGetPassed(scr_globaltile_get("rentRoomTimestamp"), 3);
        _rent = max(0, _rent - _daysPassed) + _days;
        scr_globaltile_set("rentRoomDays", _rent);
        scr_globaltile_set("rentRoomTimestamp", scr_timeGetTimestamp());
    }
}

function scr_innkeeper_is_rent_active()
{
    var _rent_days = scr_globaltile_get("rentRoomDays");
    var _rent_timestamp = scr_globaltile_get("rentRoomTimestamp");
    return _rent_days >= 0 && scr_timeGetPassed(_rent_timestamp, 3) < _rent_days;
}

function scr_innkeeper_get_bed_price(arg0 = -1)
{
    var _room_type = scr_globaltile_get("room_type");
    var _price = 15;
    var _days = 1;
    
    if (arg0 == -1)
    {
        var _index = scr_dialogue_variable_get("RentOptionIndex");
        
        if (is_numeric(_index))
            arg0 = _index;
    }
    
    arg0++;
    
    switch (_room_type)
    {
        case "r_Brynn_NE":
            _price = 25;
            _days = 1;
            
            if (arg0 == 2)
            {
                _price = 150;
                _days = 7;
            }
            else if (arg0 == 3)
            {
                _price = 250;
                _days = 14;
            }
            
            break;
        
        case "r_Brynn_NW":
            _price = 100;
            _days = 1;
            
            if (arg0 == 2)
            {
                _price = 600;
                _days = 7;
            }
            else if (arg0 == 3)
            {
                _price = 1000;
                _days = 14;
            }
            
            break;
        
        case "r_Brynn_SE":
            _price = 20;
            _days = 1;
            
            if (arg0 == 2)
            {
                _price = 120;
                _days = 7;
            }
            else if (arg0 == 3)
            {
                _price = 200;
                _days = 14;
            }
            
            break;
        
        case "r_Brynn_SW":
            _price = 25;
            _days = 1;
            
            if (arg0 == 2)
            {
                _price = 125;
                _days = 7;
            }
            else if (arg0 == 3)
            {
                _price = 250;
                _days = 14;
            }
            
            break;
        
        default:
            if (room == r_Denbrie || room == r_Denbrie_Church)
            {
                _price = 10;
                _days = 1;
                
                if (arg0 == 2)
                {
                    _price = 60;
                    _days = 7;
                }
                else if (arg0 == 3)
                {
                    _price = 100;
                    _days = 14;
                }
            }
            else if (room == r_KH_manor_inside || room == r_KH_manor_inside2floor || room == r_KenricksHomestead)
            {
                _price = 50;
                _days = 1;
            }
            else if (room == r_tavernWillow1floor || room == r_tavernWillow2floor)
            {
                _price = 35;
                _days = 1;
                
                if (arg0 == 2)
                {
                    _price = 210;
                    _days = 7;
                }
                else if (arg0 == 3)
                {
                    _price = 350;
                    _days = 14;
                }
            }
            else if (scr_globaltile_get("boarHeadReturned"))
            {
                _price = 10;
                _days = 1;
                
                if (arg0 == 2)
                {
                    _price = 60;
                    _days = 7;
                }
                else if (arg0 == 3)
                {
                    _price = 100;
                    _days = 14;
                }
            }
            else
            {
                _price = 15;
                _days = 1;
                
                if (arg0 == 2)
                {
                    _price = 90;
                    _days = 7;
                }
                else if (arg0 == 3)
                {
                    _price = 150;
                    _days = 14;
                }
            }
            
            break;
    }
    
    return [_price, _days];
}

function scr_innk_check_boar_head()
{
    if (!scr_instance_exists_item(5138))
        return 0;
    else
        return 1;
}

function scr_innk_boar_head_complete()
{
    scr_delete_item(5138);
    
    with (o_npc_innkeeper_osbrook)
    {
        var _sell_price = scr_npc_get_global_info("bonus_selling_price");
        scr_npc_set_global_info("bonus_selling_price", _sell_price - 0.1);
    }
    
    scr_globaltile_set("boarHeadReturned", true);
    var _reputation = scr_globaltile_reputation_calc(100);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("dialogue", _reputation), global.osbrook_x, global.osbrook_y);
    scr_steam_achivment("Don't_Lose_Your_Head");
}

function scr_innk_check_free_beer()
{
    if (scr_globaltile_get("boarHeadReturned"))
    {
        var _tavernRewardTimestamp = scr_globaltile_get("tavernRewardTimestamp");
        
        if (_tavernRewardTimestamp == -4 || scr_timeGetPassed(_tavernRewardTimestamp, 3) >= 1)
            return true;
    }
    
    return false;
}
