function scr_weapon_id_get_name()
{
    var _size = array_length(global.weapons_csv);
    
    for (var i = 0; i < _size; i++)
    {
        var _value = scr_csv_colum_parse("id", i, global.weapons_csv);
        
        if (argument_count > 1)
        {
            var _array = tmc_string_split(_value, " ");
            
            for (var j = 0; j < array_length(_array); j++)
            {
                if (_array[j] == argument[0])
                    return global.weapons_csv[i][0];
            }
        }
        else if (_value == argument[0])
        {
            return global.weapons_csv[i][0];
        }
    }
    
    _size = array_length(global.armor_csv);
    
    for (var i = 0; i < _size; i++)
    {
        var _value = scr_csv_colum_parse("id", i, global.armor_csv);
        
        if (argument_count > 1)
        {
            var _array = tmc_string_split(_value, " ");
            
            for (var j = 0; j < array_length(_array); j++)
            {
                if (_array[j] == argument[0])
                    return global.armor_csv[i][0];
            }
        }
        else if (_value == argument[0])
        {
            return global.armor_csv[i][0];
        }
    }
}
