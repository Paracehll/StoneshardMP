function scr_isInFog(arg0, arg1, arg2 = true, arg3 = false)
{
    if (!global.fog)
        return false;
    
    if (!arg2)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    var _isInFog = false;
    
    with (o_fogrender)
    {
        if (arg3)
            _isInFog = !ds_grid_get_ext(fogmap, arg0, arg1, true);
        
        if (!_isInFog)
            _isInFog = ds_grid_get_ext(fogTiles, arg0, arg1, true);
    }
    
    return _isInFog;
}
