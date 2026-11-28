function scr_shockwaveCreate(arg0, arg1, arg2 = 128, arg3 = 60)
{
    with (instance_create_depth(arg0, arg1, 0, o_shockwave_distortion_wave))
    {
        size = arg2;
        time_max = arg3;
        return id;
    }
    
    return -4;
}
