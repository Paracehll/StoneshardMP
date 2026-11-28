function scr_hoversCaravanUpgradesArrayGenerate(arg0)
{
    var _upgradesString = "";
    var _upgradesArray = [];
    
    with (arg0)
    {
        if (object_is(object_index, 8074))
        {
            var _itemDataMap = (object_index == o_inv_slot) ? ds_map_find_value(global.weapons_stat, idName) : ds_map_find_value(global.consum_stat_data, idName);
            
            if (!__is_undefined(_itemDataMap))
                _upgradesString = ds_map_find_value_ext(_itemDataMap, "upgrade", "");
        }
    }
    
    if (_upgradesString != "")
    {
        _upgradesArray = string_split_custom(_upgradesString, ", ");
        var _upgradesRemoveArray = [];
        var _raceKey = scr_atr("raceKey");
        
        switch (_raceKey)
        {
            case "Human":
                array_push(_upgradesRemoveArray, "ShrineDwarf", "ShrineElf");
                break;
            
            case "Dwarf":
                array_push(_upgradesRemoveArray, "ShrineHuman", "ShrineElf");
                break;
            
            case "Elf":
                array_push(_upgradesRemoveArray, "ShrineHuman", "ShrineDwarf");
                break;
        }
        
        var _upgradesRemoveArrayLength = array_length(_upgradesRemoveArray);
        
        for (var _i = 0; _i < _upgradesRemoveArrayLength; _i++)
        {
            var _upgradeRemoveKey = _upgradesRemoveArray[_i];
            var _upgradeRemoveIndex = scr_array_get_index(_upgradesArray, _upgradeRemoveKey);
            
            if (_upgradeRemoveIndex != -1)
                array_delete(_upgradesArray, _upgradeRemoveIndex, 1);
        }
    }
    
    return _upgradesArray;
}
