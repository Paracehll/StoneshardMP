if (needBorderTransition)
{
    if (!instance_exists(o_tile_transition))
    {
        scr_transition_up();
        scr_transition_down();
        scr_transition_left();
        scr_transition_right();
        
        with (instance_create_depth(0, 0, 0, o_locationBorder))
            image_index = 1;
        
        with (instance_create_depth(room_width - 26, 0, 0, o_locationBorder))
            image_index = 3;
        
        with (instance_create_depth(0, room_height - 26, 0, o_locationBorder))
            image_index = 5;
        
        with (instance_create_depth(room_width - 26, room_height - 26, 0, o_locationBorder))
            image_index = 7;
        
        __show_debug_message("TRANSITION GENERATION");
    }
}

instance_create_depth(0, 0, 0, o_hut_wall);
instance_create_depth(room_width - 26, 0, 0, o_hut_wall);
instance_create_depth(0, room_height - 26, 0, o_hut_wall);
instance_create_depth(room_width - 26, room_height - 26, 0, o_hut_wall);
