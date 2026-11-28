function scr_partitionSpriteList(arg0, arg1, arg2)
{
    var _list = arg0;
    var _start = arg1;
    var _end = arg2;
    var _marker = _start;
    
    for (var i = _start; i < _end; i++)
    {
        var firstSprite = ds_list_find_value(_list, i);
        var secondSprite = ds_list_find_value(_list, _end);
        
        if (firstSprite[UnknownEnum.Value_7] < secondSprite[UnknownEnum.Value_7])
        {
            _temp = ds_list_find_value(_list, _marker);
            ds_list_set(_list, _marker, ds_list_find_value(_list, i));
            ds_list_set(_list, i, _temp);
            _marker += 1;
        }
    }
    
    var _temp = ds_list_find_value(_list, _marker);
    ds_list_set(_list, _marker, ds_list_find_value(_list, _end));
    ds_list_set(_list, _end, _temp);
    return _marker;
}

enum UnknownEnum
{
    Value_7 = 7
}
