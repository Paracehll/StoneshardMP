function scr_psy_diet_data_add(arg0, arg1)
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    with (o_player)
    {
        var _data = __dsDebuggerMapCreate();
        ds_map_set(_data, "type", arg0);
        ds_map_set(_data, "time", arg1);
        var _list = ds_map_find_value(psyData, "DietMoraleList");
        var _index = ds_list_size(_list);
        ds_list_add(_list, _data);
        ds_list_mark_as_map(_list, _index);
        var _count = _index + 1;
        
        while (_count > 40)
        {
            var _map = ds_list_find_value(_list, 0);
            _map = __dsDebuggerMapDestroy(_map);
            ds_list_delete(_list, 0);
            _count--;
        }
    }
}
