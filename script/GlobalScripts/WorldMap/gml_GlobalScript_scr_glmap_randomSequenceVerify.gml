function scr_glmap_randomSequenceVerify()
{
    var _listSize = ds_list_size(global.globalmapRandomSequenceList);
    var _verify = true;
    
    if (_listSize == 10)
    {
        for (var _i = 0; _i < _listSize; _i++)
        {
            if (ds_list_find_value(global.globalmapRandomSequenceList, _i) != irandom(1000000))
                _verify = false;
        }
    }
    
    return _verify;
}
