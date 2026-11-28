function scr_atlasRenderSurfaceGetRead()
{
    var _surfaceID = -1;
    
    with (o_atlasRenderController)
    {
        _surfaceID = surfaceRead;
        
        if (_surfaceID != -1 && !surface_exists(_surfaceID))
            _surfaceID = -1;
    }
    
    return _surfaceID;
}
