function scr_atlasRenderSurfaceGet(arg0)
{
    var _surfaceID = -1;
    
    with (o_atlasRenderController)
    {
        _surfaceID = ds_list_find_value_ext(surfacesList, arg0, -1);
        
        if (_surfaceID != -1 && !surface_exists(_surfaceID))
            _surfaceID = -1;
    }
    
    return _surfaceID;
}
