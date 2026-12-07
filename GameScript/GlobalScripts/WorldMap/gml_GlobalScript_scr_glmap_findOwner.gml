function scr_glmap_findOwner(arg0)
{
    var location = scr_glmap_getLocation(arg0);
    
    if (!__is_undefined(location))
    {
        var owner = instance_nearest(location.x * 52, location.y * 52, o_globalmap_settlement);
        return owner;
    }
    
    return -4;
}
