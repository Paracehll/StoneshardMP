function scr_glmap_getCirleCoordinateArray(arg0, arg1, arg2)
{
    if (arg2 == 0)
        return [new Vector2(arg0, arg1)];
    
    var inCircle = false;
    var list = __dsDebuggerListCreate();
    var _x = arg0 - arg2;
    
    while (_x < (arg0 + arg2))
    {
        var _y = arg1 - arg2;
        
        while (_y < (arg1 + arg2))
        {
            var coordIn = sqr(_x - arg0) + sqr(_y - arg1);
            inCircle = coordIn < sqr(arg2);
            
            if (inCircle)
            {
                if (_x > 0 && _y > 0 && _x < global.glmapEndX && _y < global.glmapEndY)
                    ds_list_add(list, new Vector2(_x, _y, point_distance(arg0, arg1, _x, _y)));
            }
            
            _y++;
        }
        
        _x++;
    }
    
    var size = ds_list_size(list);
    var array = array_create(size);
    
    for (var i = 0; i < size; i++)
        array[i] = ds_list_find_value(list, i);
    
    list = __dsDebuggerListDestroy(list);
    return array;
}
