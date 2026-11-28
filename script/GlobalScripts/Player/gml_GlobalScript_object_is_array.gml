function object_is_array(arg0, arg1)
{
    var _ancestorsIndexesArrayLength = array_length(arg1);
    
    for (var _i = 0; _i < _ancestorsIndexesArrayLength; _i++)
    {
        var _ancestorIndex = arg1[_i];
        
        if (arg0 == _ancestorIndex || object_is_ancestor(arg0, _ancestorIndex))
            return true;
    }
    
    return false;
}
