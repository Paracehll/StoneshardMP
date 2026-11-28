function scr_atlasRenderCleanUp(arg0 = 0)
{
    var _listSize = max(0, ds_list_size(surfacesList) - arg0);
    var _i = max(0, arg0 - 1);
    
    repeat (_listSize)
    {
        var _placesArray = ds_list_find_value(placesList, _i);
        var _surface = ds_list_find_value(surfacesList, _i);
        
        if (arg0 == 0 || array_length(_placesArray) == 1)
        {
            surface_free(_surface);
            ds_list_delete(placesList, _i);
            ds_list_delete(surfacesList, _i);
        }
        else
        {
            _i++;
        }
    }
    
    if (arg0 == 0)
    {
        placesList = __dsDebuggerListDestroy(placesList);
        surfacesList = __dsDebuggerListDestroy(surfacesList);
    }
}
