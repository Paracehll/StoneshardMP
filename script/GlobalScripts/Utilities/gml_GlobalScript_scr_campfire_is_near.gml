function scr_campfire_is_near(arg0 = 5376)
{
    if (!instance_exists(arg0))
        return false;
    
    var _campfire = instance_nearest(arg0.x, arg0.y, o_campfire_parent);
    
    if (_campfire)
    {
        if (scr_tile_distance(arg0, _campfire) <= 2 && _campfire.is_fire)
            return true;
    }
    
    return false;
}
