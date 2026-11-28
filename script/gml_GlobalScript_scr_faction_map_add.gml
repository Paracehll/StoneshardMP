function scr_faction_map_add(arg0)
{
    if (global.faction_map == -4)
        exit;
    
    if (!instance_is(arg0, 3804))
        exit;
    
    var _map = global.faction_map;
    var _key = arg0.subfaction_key;
    
    if (!ds_map_exists(_map, _key))
        ds_map_add_list(_map, _key, __dsDebuggerListCreate());
    
    var _list = ds_map_find_value(_map, _key);
    
    if (ds_list_find_index(_list, arg0) == -1)
        ds_list_add(_list, arg0);
}
