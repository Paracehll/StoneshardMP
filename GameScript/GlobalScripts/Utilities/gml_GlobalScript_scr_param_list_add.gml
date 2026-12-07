function scr_param_list_add(arg0, arg1 = "HEADER", arg2 = 16777215, arg3 = -4, arg4 = -4)
{
    var _text = ds_map_find_value(global.attribute, arg0);
    var _description = "N/A";
    
    if (__is_undefined(_text))
    {
        _text = arg0;
    }
    else
    {
        if (global.is_devinfo)
        {
            with (o_player)
            {
                var _size = ds_list_size(buffer_buff_list);
                _description = "";
                
                for (var i = 0; i < _size; i += 4)
                {
                    var _atr_key = ds_list_find_value(buffer_buff_list, i);
                    
                    if (_atr_key == arg0 || string_count(arg0, _atr_key))
                    {
                        var _exist_value = ds_list_find_value(buffer_buff_list, i + 1);
                        var _duration = ds_list_find_value(buffer_buff_list, i + 2);
                        var _source = ds_list_find_value(buffer_buff_list, i + 3);
                        
                        if (_duration == -4)
                            _duration = "";
                        
                        var _name = ds_map_find_value(global.attribute, arg0);
                        
                        if (__is_undefined(_name))
                            _name = arg0;
                        
                        _description += (_name + " " + string(_exist_value) + " " + string(_duration) + " " + string(_source));
                        
                        if (i < (_size - 4))
                            _description += "\n";
                    }
                }
            }
        }
        else
        {
            _description = ds_map_find_value_ext(global.attribute_desc, arg0, "N/A");
        }
        
        if (_description != "N/A" && arg4 != -4)
        {
            var _placeholdersArrayLength = array_length(arg4);
            
            for (var _i = 0; _i < _placeholdersArrayLength; _i += 2)
                _description = string_replace_all(_description, arg4[_i], string(arg4[_i + 1]));
        }
    }
    
    ds_list_add(textsList, _text);
    ds_list_add(valuesList, arg1);
    ds_list_add(colorsList, arg2);
    ds_list_add(paramsList, arg3);
    ds_list_add(descriptionsList, _description);
}
