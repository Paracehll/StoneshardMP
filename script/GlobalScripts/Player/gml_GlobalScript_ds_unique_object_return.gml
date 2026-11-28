function ds_unique_object_return(arg0, arg1)
{
    var _array = ds_map_find_value(global.uniqueElement, arg0);
    var exitcount = 0;
    var size = array_length(_array);
    
    if (size == 0)
    {
        if (canRepeat)
        {
            var arhiveElement = ds_map_find_value(global.uniqueElementArhive, arg0);
            var targetElement = ds_map_find_value(global.uniqueElement, arg0);
            array_copy(targetElement, 0, arhiveElement, 0, array_length(arhiveElement));
        }
        else
        {
            return undefined;
        }
    }
    
    var rnd = array_length(_array) - 1;
    var rndIndex = irandom(rnd);
    var object = _array[rndIndex];
    array_delete(_array, rndIndex, 1);
    ds_map_set(global.uniqueElement, arg0, _array);
    return object;
}
