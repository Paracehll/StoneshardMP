function detailed_items_get_caravan_info(arg0)
{
    var _item = arg0;
    
    if (!instance_exists(_item))
        return "";
    
    var _result = "";
    var _idName = "";
    
    with (_item)
    {
        if (variable_instance_exists(id, "idName"))
            _idName = idName;
        else if (object_index == o_inv_slot)
            _idName = ds_map_find_value_ext(data, "idName", "");
        else
            _idName = object_get_name(object_index);
    }
    
    if (_idName == "")
        return "";
    
    var _upgradesArray = scr_hoversCaravanUpgradesArrayGenerate(_item);
    var _upgradesCount = array_length(_upgradesArray);
    
    if (_upgradesCount == 0)
        return "";
    
    for (var _i = 0; _i < _upgradesCount; _i++)
    {
        var _upgradeKey = _upgradesArray[_i];
        var _title = _upgradeKey;
        
        if (variable_global_exists("caravan_upgrade_names") && ds_exists(global.caravan_upgrade_names, ds_type_map))
            _title = ds_map_find_value_ext(global.caravan_upgrade_names, _upgradeKey, _upgradeKey);
        
        var _isOpen = scr_caravanUpgradeIsOpen(_upgradeKey);
        
        if (_isOpen)
        {
            if (_result != "")
                _result += "\n";
            
            _result += ("[" + gml_Script_detailed_items_text("caravan_header") + ": " + _title + "] [" + gml_Script_detailed_items_text("unlocked") + "]");
        }
        else
        {
            var _reqCount = gml_Script_detailed_items_get_caravan_req_count(_upgradeKey, _idName);
            var _invCount = gml_Script_detailed_items_count_bag(_idName);
            var _stashCount = gml_Script_detailed_items_count_stash(_idName);
            
            if (_result != "")
                _result += "\n";
            
            _result += ("[" + gml_Script_detailed_items_text("caravan_header") + ": " + _title + "] " + gml_Script_detailed_items_text("required") + ": " + string(_reqCount) + " (" + gml_Script_detailed_items_text("bag") + ": " + string(_invCount) + " / " + gml_Script_detailed_items_text("chest") + ": " + string(_stashCount) + ")");
        }
    }
    
    return _result;
}
