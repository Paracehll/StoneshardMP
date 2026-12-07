function scr_console_dropinv()
{
    var _argumentsArray = argument[0];
    var _argumentsArrayLength = array_length(_argumentsArray);
    var _dropName = _argumentsArray[0];
    var _dropAmount = 1;
    var _dropRarity = 1;
    var _dropDurability = 100;
    var _temp = 0;
    var _dropInstance = -4;
    
    if (_argumentsArrayLength >= 2)
    {
        _temp = string_to_real(_argumentsArray[1]);
        
        if (_temp)
        {
            if (_temp > 10)
                _dropAmount = 10;
            else
                _dropAmount = _temp;
        }
    }
    
    if (_argumentsArrayLength >= 3)
    {
        _temp = string_to_real(_argumentsArray[2]);
        
        if (_temp == UnknownEnum.Value_1 || _temp == UnknownEnum.Value_2 || _temp == UnknownEnum.Value_3 || _temp == UnknownEnum.Value_5)
            _dropRarity = _temp;
    }
    
    if (_argumentsArrayLength >= 4)
    {
        _temp = string_to_real(_argumentsArray[3]);
        
        if (_temp)
            _dropDurability = _temp;
    }
    
    with (o_inventory)
    {
        repeat (_dropAmount)
        {
            if (__asset_get_index("o_inv_" + string(_dropName)))
            {
                _dropInstance = scr_inventory_add_item(__asset_get_index("o_inv_" + string(_dropName)));
                
                if (_dropInstance)
                {
                    with (_dropInstance)
                    {
                    }
                }
            }
            else
            {
                _dropInstance = scr_inventory_add_weapon(string_replace_all(_dropName, "_", " "));
                
                if (!_dropInstance)
                    _dropInstance = scr_inventory_add_weapon(scr_weapon_id_get_name(_dropName));
                
                if (_dropInstance)
                {
                    with (_dropInstance)
                    {
                        determined_quality = _dropRarity;
                        ds_map_replace(data, "Duration", _dropDurability);
                    }
                }
            }
        }
    }
    
    if (_dropInstance)
        scr_console_output_list("Item '" + string(_dropName) + "' dropped in your inventory", green);
    else
        scr_console_output_list("Item '" + string(_dropName) + "' not found", red);
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_5 = 5
}
