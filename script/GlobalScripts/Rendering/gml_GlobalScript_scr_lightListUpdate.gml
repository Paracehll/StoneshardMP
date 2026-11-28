function scr_lightListUpdate(arg0)
{
    var _listSize = ds_list_size(arg0);
    var _i = 0;
    
    repeat (_listSize)
    {
        var _light = ds_list_find_value(arg0, _i);
        
        if (!instance_exists(_light) && !scr_instanceExistsCulled(_light))
            ds_list_delete(arg0, _i);
        else
            _i++;
    }
}
