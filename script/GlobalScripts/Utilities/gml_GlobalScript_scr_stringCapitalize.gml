function scr_stringCapitalize(arg0, arg1 = false)
{
    var _capitalize = true;
    
    if (arg1)
    {
        var _language = global.language;
        _capitalize = _language == 2 || _language == 4 || _language == 6 || _language == 7 || _language == 8 || _language == 10;
    }
    
    if (_capitalize)
    {
        var _stringArray = string_split_custom(arg0);
        var _stringArrayLength = array_length(_stringArray);
        var _space = scr_actionsLogGetSpace();
        arg0 = "";
        
        for (var _i = 0; _i < _stringArrayLength; _i++)
        {
            if (_i != 0)
                arg0 += _space;
            
            arg0 += scr_stringTransformFirst(_stringArray[_i], true);
        }
    }
    
    return arg0;
}
