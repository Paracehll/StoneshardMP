function scr_bgRenderCreateDecal()
{
    with (instance_create_depth(x, y, 0, o_bgSimpleDecal))
    {
        sprite_index = argument[0];
        image_index = irandom(image_number - 1);
        
        if (argument_count > 1)
            x = argument[1];
        
        if (argument_count > 2)
            y = argument[2];
        
        if (argument_count > 3)
            image_index = argument[3];
        
        if (argument_count > 4)
            image_xscale = argument[4];
        
        if (argument_count > 5)
            image_yscale = argument[5];
        
        if (argument_count > 6)
            image_angle = argument[6];
        
        if (argument_count > 7)
            image_alpha = argument[7];
    }
}
