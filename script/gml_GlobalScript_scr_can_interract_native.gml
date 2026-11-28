function scr_can_interract_native(arg0, arg1, arg2)
{
    if (instance_exists(o_player))
    {
        if (!instance_exists(arg0) || !instance_exists(arg1))
            return 0;
        
        return scr_tile_distance_min(arg0, arg1) <= arg2;
    }
}
