function scr_biome_cart_road_collect(arg0, arg1)
{
    var _roadsArray = [];
    var _roadsListSize = ds_list_size(arg1);
    
    for (var _r = 0; _r < _roadsListSize; _r++)
    {
        var _roadID = ds_list_find_value(arg1, _r);
        
        if (instance_is(_roadID, arg0))
            array_push(_roadsArray, _roadID);
    }
    
    return _roadsArray;
}
