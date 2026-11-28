function scr_curse_replace_value(arg0, arg1)
{
    var list = ds_map_find_value(data, "Curse");
    var index = ds_list_find_index(list, arg0);
    
    if (index >= 0)
    {
        ds_list_replace(list, index + 1, arg1);
        ds_map_replace(data, arg0, arg1);
    }
}

function scr_curse_add_value(arg0, arg1)
{
    ds_list_add(curse_list, arg0, arg1);
    var _existValue = ds_map_find_value(data, arg0);
    
    if (__is_undefined(_existValue))
        _existValue = 0;
    
    ds_map_replace(data, arg0, arg1 + _existValue);
}
