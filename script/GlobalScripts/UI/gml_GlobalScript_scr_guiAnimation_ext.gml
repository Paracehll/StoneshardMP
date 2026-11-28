function scr_guiAnimation_ext()
{
    with (instance_create_depth(argument[0], argument[1], 0, o_gui_animation))
    {
        sprite_index = argument[2];
        
        if (argument_count > 3)
            charges = argument[3];
        
        if (argument_count > 4)
            image_speed = argument[4];
        
        if (argument_count > 5)
            n_alpha = argument[5];
        
        if (argument_count > 6)
            blend = argument[6];
        
        if (argument_count > 7)
            draw_with_alpha = argument[7];
        
        block_disable_frame = (image_number - 1) / 2;
        owner = other.id;
        scr_set_lt();
        return id;
    }
}
