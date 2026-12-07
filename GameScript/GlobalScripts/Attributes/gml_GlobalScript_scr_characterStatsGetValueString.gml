function scr_characterStatsGetValueString(arg0)
{
    var _value = scr_characterStatsGetValue(arg0);
    var _valueString = "-";
    
    if (_value == 0)
        return _valueString;
    
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    var _space = scr_actionsLogGetSpace();
    
    switch (arg0)
    {
        case "visitTiles":
            var _percent = min(100, (_value / scr_glmap_getLocationsCount()) * 100);
            _valueString = scr_stringNumberFormat(math_precision(_percent, 1)) + "%";
            break;
        
        case "healthLowest":
            _valueString = string(_value) + "%";
            break;
        
        case "consumableFav":
            _valueString = ds_map_find_value_ext(global.consum_name, _value, _value);
            break;
        
        case "favFood":
            _valueString = ds_map_find_value_ext(global.consum_name, _value, _value);
            _valueString += (_space + _openRoundBracket + string(scr_characterStatsGetValue("favFoodCount")) + _closeRoundBracket);
            break;
        
        case "incomeTrade":
        case "incomeReward":
        case "incomeLoot":
            var _percent = math_precision((_value / scr_characterStatsGetValue("income")) * 100);
            _valueString = string(_value) + _space + _openRoundBracket + scr_stringNumberFormat(_percent) + "%" + _closeRoundBracket;
            break;
        
        case "spentEquipment":
        case "spentRepair":
        case "spentCabs":
        case "spentRent":
        case "spentConsumables":
        case "spentFood":
        case "spentDrinks":
        case "spentMedicine":
        case "spentDrugs":
        case "spentPotions":
        case "spentFines":
        case "spentDialogues":
        case "spentCommodities":
            var _percent = math_precision((_value / scr_characterStatsGetValue("spent")) * 100);
            _valueString = string(_value) + _space + _openRoundBracket + scr_stringNumberFormat(_percent) + "%" + _closeRoundBracket;
            break;
        
        case "timeDungeon":
        case "timeSurface":
        case "timeTown":
        case "timeSleep":
        case "timePrison":
        case "timeOptimism":
        case "timeRain":
        case "timeRoad":
            var _minutes = floor((_value * 30) / 60);
            var _days = floor(_minutes / 1440);
            var _hours = floor(_minutes / 60) - (_days * 24);
            
            if (_days != 0 || _hours != 0)
            {
                _valueString = "";
                
                if (_days != 0)
                    _valueString += (string(_days) + _space + scr_pluralFormChoose(_days, ds_list_find_value(global.other_hover, 53)));
                
                if (_hours != 0)
                {
                    _valueString += ((_days != 0) ? _space : "");
                    _valueString += (string(_hours) + _space + scr_pluralFormChoose(_hours, ds_list_find_value(global.other_hover, 74)));
                }
            }
            
            break;
        
        default:
            _valueString = string(_value);
            break;
    }
    
    return _valueString;
}
