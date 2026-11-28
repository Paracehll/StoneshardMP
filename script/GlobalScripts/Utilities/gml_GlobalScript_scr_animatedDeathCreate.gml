function scr_animatedDeathCreate(arg0, arg1 = false, arg2 = false)
{
    with (instance_create_depth(x, y, depth, o_animated_corpse))
    {
        sprite_index = arg0;
        image_xscale = other.image_xscale;
        
        if (arg1)
            scr_set_lt();
        
        is_delete = arg2;
    }
}
