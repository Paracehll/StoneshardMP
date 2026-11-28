function scr_atlasRenderSurfaceGetWrite()
{
    var _surfaceID = -1;
    
    with (o_atlasRenderController)
    {
        _surfaceID = surfaceWrite;
        
        if (_surfaceID != -1 && !surface_exists(_surfaceID))
            _surfaceID = -1;
    }
    
    return _surfaceID;
}
