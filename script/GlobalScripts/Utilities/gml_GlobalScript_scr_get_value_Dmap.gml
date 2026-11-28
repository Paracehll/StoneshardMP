function scr_get_value_Dmap()
{
    var main_map;
    
    if (argument_count > 2)
        main_map = argument[2];
    else
        main_map = map_skills;
    
    var map = ds_map_find_value(main_map, argument[0]);
    
    if (!__is_undefined(map))
    {
        var _value = ds_map_find_value(map, argument[1]);
        
        if (!__is_undefined(_value))
            return _value;
        else
            return 0;
    }
    else
    {
        return 0;
    }
}

function scr_skill_set_value(arg0, arg1, arg2)
{
    var _map = ds_map_find_value(map_skills, arg0);
    
    if (!__is_undefined(_map))
        ds_map_replace(_map, arg1, arg2);
}
