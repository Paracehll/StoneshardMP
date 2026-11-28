function scr_lightExistsList(arg0)
{
    var _listSize = ds_list_size(arg0);
    var _exists = false;
    
    for (var _i = 0; _i < _listSize; _i++)
    {
        var _light = ds_list_find_value(arg0, _i);
        
        if (instance_exists(_light) && _light.visible)
        {
            _exists = true;
            break;
        }
    }
    
    return _exists;
}
