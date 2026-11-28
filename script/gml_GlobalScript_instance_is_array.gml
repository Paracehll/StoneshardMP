function instance_is_array(arg0, arg1)
{
    with (arg0)
    {
        var _ancestorsIndexesArrayLength = array_length(arg1);
        
        for (var _i = 0; _i < _ancestorsIndexesArrayLength; _i++)
        {
            var _ancestorIndex = arg1[_i];
            
            if (object_index == _ancestorIndex || object_is_ancestor(object_index, _ancestorIndex))
                return true;
        }
    }
    
    return false;
}
