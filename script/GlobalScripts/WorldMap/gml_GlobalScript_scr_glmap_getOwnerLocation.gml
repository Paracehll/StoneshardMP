function scr_glmap_getOwnerLocation(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
    {
        _owner = 
        {
            x: arg0,
            y: arg1
        };
        return _owner;
    }
    
    var _owner = scr_glmap_getLocation(scr_globaltile_get("Owner", arg0, arg1));
    
    if (__is_undefined(_owner))
    {
        _owner = 
        {
            x: arg0,
            y: arg1
        };
    }
    
    return _owner;
}
