function scr_hoversAttributesRemoveValues(arg0, arg1)
{
    var _arrayLength = array_length(arg0);
    
    if (_arrayLength > 0)
    {
        var _removeArrayLength = array_length(arg1);
        
        for (var _i = 0; _i < _removeArrayLength; _i += 2)
        {
            var _removeKey = arg1[_i];
            var _arrayIndex = scr_array_get_index(arg0, _removeKey);
            
            if (_arrayIndex != -1)
                arg0[_arrayIndex + 1] -= arg1[_i + 1];
        }
    }
    
    return arg0;
}
