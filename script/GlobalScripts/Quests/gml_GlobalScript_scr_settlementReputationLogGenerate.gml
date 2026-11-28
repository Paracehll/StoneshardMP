function scr_settlementReputationLogGenerate(arg0)
{
    var _logKey = ds_map_find_value_ext(arg0, "type", "N/A");
    var _log = ds_map_find_value_ext(global.rep_history, _logKey, "logKey[" + _logKey + "]");
    var _reputation = ds_map_find_value_ext(arg0, "reputation", 0);
    var _locationTitleKey = ds_map_find_value_ext(arg0, "locationTitleKey", "N/A");
    var _questKey = ds_map_find_value_ext(arg0, "questKey", "N/A");
    var _contractIndex = ds_map_find_value_ext(arg0, "contractIndex", -4);
    
    if (_locationTitleKey != "N/A")
    {
        var _locationName = ds_map_find_value_ext(global.location_titles, _locationTitleKey, "N/A");
        _log = string_replace_all(_log, "%town_name%", _locationName);
    }
    
    if (_questKey != "N/A")
    {
        if (!__is_undefined(ds_map_find_value(global.questsDataMap, _questKey)))
        {
            var _questNameKey = ds_map_find_value(ds_map_find_value(global.questsDataMap, _questKey), "Name");
            var _questName = questText(_questNameKey);
            _log = string_replace_all(_log, "%quest_name%", _questName);
            _log = string_replace_all(_log, "%commission_name%", _questName);
        }
        else
        {
            _log = string_replace_all(_log, "%quest_name%", _questKey);
        }
    }
    
    if (_contractIndex != -4)
    {
        var _contractName = scr_contract_find_text(scr_contract_get(_contractIndex, "contract_id"), 1);
        _log = string_replace_all(_log, "%contract_name%", _contractName);
    }
    
    var _reputationString = (_reputation > 0) ? ("+" + string(_reputation)) : string(_reputation);
    _log = string_replace_all(_log, "%rep_amount%", _reputationString);
    return _log;
}
