function scr_atlasRenderSurfacesValidate()
{
    surface_set_reset_camera(false);
    var _listSize = ds_list_size(surfacesList);
    
    for (var _i = 0; _i < _listSize; _i++)
    {
        ds_list_set(placesList, _i, [2048, 2048, 0, 0]);
        ds_list_set(surfacesList, _i, surface_create_validate(ds_list_find_value(surfacesList, _i), 2048, 2048, true));
    }
    
    surface_set_reset_camera(true);
}
