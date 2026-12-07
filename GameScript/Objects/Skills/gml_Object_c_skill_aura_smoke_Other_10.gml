if (duration != -4)
{
    duration--;
    tile_grid_weight = 4 + (duration div 2);
    
    if (duration <= 0)
    {
        if (!animation_destroy)
        {
            with (scr_guiAnimation(2030, 1, image_speed, false))
            {
                image_blend = other.image_blend;
                depth_update = false;
                depth = other.depth;
                isBlockActions = false;
            }
            
            event_user(5);
        }
        else
        {
            is_execute = true;
        }
    }
}

activation_duration--;

if (activation_duration <= 0)
    event_user(3);

target_execute_array = [];
