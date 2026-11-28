function scr_block_effect_create(arg0, arg1 = -45, arg2 = 0)
{
    with (instance_create_depth(arg0.x + (arg2 * image_xscale), arg0.y - arg2, arg0.depth - 1, o_block))
    {
        sdir = arg1;
        xx = arg0.x;
        yy = arg0.y;
        return id;
    }
    
    return -4;
}
