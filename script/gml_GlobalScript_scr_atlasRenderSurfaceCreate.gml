function scr_atlasRenderSurfaceCreate()
{
    var _surfaceIndex = -1;
    
    with (o_atlasRenderController)
    {
        var _surface = surface_create_validate(-1, 2048, 2048, true);
        var _placesArray = [2048, 2048, 0, 0];
        ds_list_add(surfacesList, _surface);
        ds_list_add(placesList, _placesArray);
        _surfaceIndex = ds_list_size(surfacesList) - 1;
    }
    
    return _surfaceIndex;
}
