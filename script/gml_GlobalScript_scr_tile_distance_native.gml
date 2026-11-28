function scr_tile_distance_native(arg0, arg1, arg2 = 1000)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return arg2;
    
    var _x = abs((arg0.x div 26) - (arg1.x div 26));
    var _y = abs((arg0.y div 26) - (arg1.y div 26));
    return max(_x, _y);
}
