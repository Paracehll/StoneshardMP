function scr_faction_map_remove(arg0)
{
    if (global.faction_map == -4)
        exit;
    
    if (!instance_is(arg0, 3804))
        exit;
    
    var _map = global.faction_map;
    var _key = arg0.subfaction_key;
    
    if (ds_map_exists(_map, _key))
    {
        var _list = ds_map_find_value(_map, _key);
        var _index = ds_list_find_index(_list, arg0);
        
        if (_index != -1)
            ds_list_delete(_list, _index);
    }
}
