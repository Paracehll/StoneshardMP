function scr_quest_get(arg0)
{
    var _map = ds_map_find_value(global.questsDataMap, arg0);
    
    if (is_numeric(_map) && ds_exists(_map, ds_type_map))
    {
        if (ds_map_exists(_map, "IsComplete"))
        {
            if (!ds_map_exists(_map, "isComplete"))
                ds_map_set(_map, "isComplete", ds_map_find_value(_map, "IsComplete"));
            
            ds_map_delete(_map, "IsComplete");
        }
    }
    
    return _map;
}
