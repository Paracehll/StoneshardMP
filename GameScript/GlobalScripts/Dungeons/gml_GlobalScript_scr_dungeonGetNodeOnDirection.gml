function scr_dungeonGetNodeOnDirection(arg0, arg1, arg2)
{
    var _curentNode = ds_map_find_value(arg0, arg1);
    var _nextNode = ds_map_find_value(_curentNode, arg2);
    
    if (!__is_undefined(_nextNode))
        return ds_map_find_value(arg0, _nextNode);
    else
        return undefined;
}
