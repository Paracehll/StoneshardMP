function scr_hoversGetSkillAttributes()
{
    var _array = [];
    var _list = mid_text;
    var _listSize = ds_list_size(_list);
    
    for (var _i = 0; _i < _listSize; _i += 3)
    {
        var _text = ds_list_find_value(_list, _i);
        var _value = ds_list_find_value(_list, _i + 1);
        var _color = ds_list_find_value(_list, _i + 2);
        
        if (variable_instance_exists(id, _value))
            _value = variable_instance_get(id, _value);
        
        array_push(_array, _text, string(_value), _color);
    }
    
    return _array;
}
