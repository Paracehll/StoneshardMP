function scr_getTrueMapSize(arg0)
{
    var trueMapSize = 0;
    var size = ds_map_size(arg0);
    var key = ds_map_find_first(arg0);
    
    for (var i = 0; i < size; i++)
    {
        trueMapSize++;
        
        if (__is_undefined(key))
            trueMapSize--;
        
        if (ds_map_is_map(arg0, key))
            trueMapSize += ds_map_size(ds_map_find_value(arg0, key));
        
        key = ds_map_find_next(arg0, key);
    }
    
    return trueMapSize;
}
