function scr_globalmapBatchCreateArray(arg0)
{
    var _array = [];
    var _listSize = ds_list_size(arg0);
    
    for (var _i = 0; _i < _listSize; _i++)
    {
        var _spriteDataArray = ds_list_find_value(arg0, _i);
        array_push(_array, _spriteDataArray[UnknownEnum.Value_2], _spriteDataArray[UnknownEnum.Value_4], _spriteDataArray[UnknownEnum.Value_0], _spriteDataArray[UnknownEnum.Value_1], _spriteDataArray[UnknownEnum.Value_5], _spriteDataArray[UnknownEnum.Value_6]);
    }
    
    return _array;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_4 = 4,
    Value_5,
    Value_6
}
