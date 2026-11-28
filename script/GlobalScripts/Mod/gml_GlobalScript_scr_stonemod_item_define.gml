function scr_stonemod_item_define(arg0, arg1, arg2, arg3, arg4)
{
    var _height = array_length(arg0 ? global.armor_csv : global.weapons_csv);
    var _header = arg0 ? global.armor_csv[0] : global.weapons_csv[0];
    var _width = array_length(_header);
    var _base = -1;
    
    for (var _i = 1; _i < _height; _i++)
    {
        var _name = arg0 ? global.armor_csv[_i][0] : global.weapons_csv[_i][0];
        
        if (_name == arg2)
        {
            _base = _i;
            break;
        }
    }
    
    if (_base < 0)
        return -4;
    
    var _row = array_create(_width, "");
    
    for (var _j = 0; _j < _width; _j++)
        _row[_j] = arg0 ? global.armor_csv[_base][_j] : global.weapons_csv[_base][_j];
    
    _row[0] = arg1;
    var _rest = arg3;
    
    while (string_length(_rest) > 0)
    {
        var _end = string_pos("|", _rest);
        var _pair = _rest;
        
        if (_end > 0)
        {
            _pair = string_copy(_rest, 1, _end - 1);
            _rest = string_delete(_rest, 1, _end);
        }
        else
        {
            _rest = "";
        }
        
        var _equals = string_pos("=", _pair);
        
        if (_equals > 0)
        {
            var _column = string_copy(_pair, 1, _equals - 1);
            var _value = string_delete(_pair, 1, _equals);
            
            for (var _k = 0; _k < _width; _k++)
            {
                if (_header[_k] == _column)
                {
                    _row[_k] = _value;
                    break;
                }
            }
        }
    }
    
    var _table = array_create(2);
    _table[0] = _header;
    _table[1] = _row;
    
    if (ds_map_exists(global.weapons_stat, arg1))
        ds_map_delete(global.weapons_stat, arg1);
    
    scr_array2d_to_map(_table, global.weapons_stat, global.weapon_string_attribute);
    
    if (arg4)
    {
        if (arg0)
            array_push(global.armor_csv, _row);
        else
            array_push(global.weapons_csv, _row);
    }
    
    var _assets = ds_map_create();
    var _baseAssets = ds_map_find_value(global.weapons_asset_data, arg2);
    
    if (!is_undefined(_baseAssets))
        ds_map_copy(_assets, _baseAssets);
    
    if (ds_map_exists(global.weapons_asset_data, arg1))
        ds_map_delete(global.weapons_asset_data, arg1);
    
    ds_map_add_map(global.weapons_asset_data, arg1, _assets);
    return _assets;
}
