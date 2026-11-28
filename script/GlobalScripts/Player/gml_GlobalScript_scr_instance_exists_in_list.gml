function scr_instance_exists_in_list(arg0, arg1 = -4, arg2 = false)
{
    if (arg1 == -4)
        arg1 = variable_instance_get_ext(id, "buffs", -4);
    
    var _count = 0;
    
    if (ds_exists(arg1, ds_type_list))
    {
        var _listSize = ds_list_size(arg1);
        
        for (var _i = 0; _i < _listSize; _i++)
        {
            var _instance = ds_list_find_value(arg1, _i);
            
            if (instance_is(_instance, arg0))
            {
                if (arg2)
                    _count++;
                else
                    return _instance;
            }
        }
    }
    
    if (arg2)
        return _count;
    
    return -4;
}
