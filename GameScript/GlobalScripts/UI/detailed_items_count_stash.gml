function detailed_items_count_stash(arg0)
{
    var _idName = arg0;
    var _asset = -4;
    var _cleanName = "";
    var _fullName = "";
    
    if (is_string(_idName))
    {
        _cleanName = _idName;
        
        if (string_pos("o_inv_", _cleanName) == 1)
            _cleanName = string_delete(_cleanName, 1, 6);
        
        _cleanName = string_lower(_cleanName);
        _fullName = "o_inv_" + _cleanName;
        _asset = __asset_get_index(_fullName);
    }
    else if (is_numeric(_idName))
    {
        _asset = _idName;
        _fullName = object_get_name(_asset);
        _cleanName = string_lower(_fullName);
        
        if (string_pos("o_inv_", _cleanName) == 1)
            _cleanName = string_delete(_cleanName, 1, 6);
    }
    
    var _count = 0;
    
    if (variable_global_exists("caravanStashDataList1"))
    {
        var _list_array = [global.caravanStashDataList1, global.caravanStashDataList2, global.caravanStashDataList3, global.caravanStashDataList4];
        
        for (var _i = 0; _i < 4; _i++)
        {
            var _stash = _list_array[_i];
            
            if (is_numeric(_stash) && ds_exists(_stash, ds_type_list))
            {
                var _size = ds_list_size(_stash);
                
                for (var _j = 0; _j < _size; _j++)
                {
                    var _loot = ds_list_find_value(_stash, _j);
                    
                    if (is_numeric(_loot) && ds_exists(_loot, ds_type_list))
                    {
                        var _objName = string_lower(string(ds_list_find_value(_loot, 0)));
                        var _match = false;
                        
                        if (_objName == _fullName || _objName == _cleanName || _objName == ("o_inv_" + _cleanName))
                        {
                            _match = true;
                        }
                        else
                        {
                            var _itemdata = ds_list_find_value(_loot, 1);
                            
                            if (is_numeric(_itemdata) && ds_exists(_itemdata, ds_type_map))
                            {
                                var _dName = string_lower(string(ds_map_find_value_ext(_itemdata, "idName", "")));
                                
                                if (_dName == _cleanName || _dName == _fullName)
                                    _match = true;
                                
                                var _bplist = ds_map_find_value(_itemdata, "lootList");
                                
                                if (!__is_undefined(_bplist) && is_numeric(_bplist) && ds_exists(_bplist, ds_type_list))
                                {
                                    var _bpsize = ds_list_size(_bplist);
                                    
                                    for (var _k = 0; _k < _bpsize; _k++)
                                    {
                                        var _bploot = ds_list_find_value(_bplist, _k);
                                        
                                        if (is_numeric(_bploot) && ds_exists(_bploot, ds_type_list))
                                        {
                                            var _bpObj = string_lower(string(ds_list_find_value(_bploot, 0)));
                                            
                                            if (_bpObj == _fullName || _bpObj == _cleanName || _bpObj == ("o_inv_" + _cleanName))
                                                _count++;
                                        }
                                    }
                                }
                            }
                        }
                        
                        if (_match)
                        {
                            var _itemdata2 = ds_list_find_value(_loot, 1);
                            var _stackAmount = 1;
                            
                            if (is_numeric(_itemdata2) && ds_exists(_itemdata2, ds_type_map))
                            {
                                if (ds_map_exists(_itemdata2, "stack"))
                                {
                                    var _st = ds_map_find_value(_itemdata2, "stack");
                                    
                                    if (is_numeric(_st) && _st > 1)
                                        _stackAmount = _st;
                                }
                            }
                            
                            _count += _stackAmount;
                        }
                    }
                }
            }
        }
    }
    
    return _count;
}
