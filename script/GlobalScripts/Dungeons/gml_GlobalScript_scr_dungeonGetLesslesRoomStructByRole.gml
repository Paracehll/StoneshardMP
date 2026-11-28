function scr_dungeonGetLesslesRoomStructByRole(arg0, arg1 = true)
{
    var _struct = undefined;
    var _roleStruct = ds_map_find_value(global.uniqueElement, arg0);
    var _roleStructSize = array_length(_roleStruct);
    
    if (arg1 && _roleStructSize == 0)
    {
        var arhiveElement = ds_map_find_value(global.uniqueElementArhive, arg0);
        var targetElement = ds_map_find_value(global.uniqueElement, arg0);
        array_copy(targetElement, 0, arhiveElement, 0, array_length(arhiveElement));
    }
    
    array_shuffle(_roleStruct);
    array_sort(_roleStruct, function(arg0, arg1)
    {
        var count_a = arg0[1];
        var count_b = arg1[1];
        
        if (count_a < count_b)
            return -1;
        
        if (count_a > count_b)
            return 1;
        
        return 0;
    });
    _struct = _roleStruct[0][0];
    array_delete(ds_map_find_value(global.uniqueElement, arg0), 0, 1);
    return _struct.Clone();
}
