function scr_journalTaskExists(arg0, arg1)
{
    var _index = -1;
    var _listSize = ds_list_size(arg0);
    
    for (var _i = 0; _i < _listSize; _i++)
    {
        var _taskIndexKey = ds_list_find_value(arg0, _i);
        
        if (_taskIndexKey == arg1)
        {
            _index = _i;
            break;
        }
    }
    
    return _index;
}
