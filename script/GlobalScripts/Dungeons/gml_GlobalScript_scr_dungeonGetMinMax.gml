function scr_dungeonGetMinMax()
{
    var _minMaxXList = __dsDebuggerListCreate();
    var _minMaxYList = __dsDebuggerListCreate();
    var _size = ds_map_size(floorGraph);
    var _key = ds_map_find_first(floorGraph);
    
    for (var i = 0; i < _size; i++)
    {
        var _room = ds_map_find_value(ds_map_find_value(floorGraph, _key), "struct");
        
        with (_room)
        {
            ds_list_add(_minMaxXList, X, X + Width);
            ds_list_add(_minMaxYList, Y, Y + Height);
        }
        
        _key = ds_map_find_next(floorGraph, _key);
    }
    
    var _minX = ds_list_find_min(_minMaxXList);
    var _minY = ds_list_find_min(_minMaxYList);
    var _maxX = ds_list_find_max(_minMaxXList);
    var _maxY = ds_list_find_max(_minMaxYList);
    _minMaxXList = __dsDebuggerListDestroy(_minMaxXList);
    _minMaxYList = __dsDebuggerListDestroy(_minMaxYList);
    return [_minX, _minY, _maxX, _maxY];
}
