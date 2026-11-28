function scr_characterStatsTypesUse(arg0, arg1)
{
    if (!(0 || global.playerGridX == -4))
    {
        var _unic_type = scr_atr(arg0);
        var _object_name = object_get_name(object_index);
        
        if (ds_list_find_index(_unic_type, _object_name) < 0)
        {
            ds_list_add(_unic_type, _object_name);
            scr_characterStatsUpdateAdd(arg1, 1);
        }
    }
}
