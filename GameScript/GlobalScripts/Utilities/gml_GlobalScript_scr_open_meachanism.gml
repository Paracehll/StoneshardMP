function scr_open_meachanism(arg0)
{
    door = arg0;
    
    if (door)
    {
        if (!object_is_ancestor(door.object_index, o_trap))
        {
            if (door.is_lock)
            {
                if (door.image_speed == 0 && scr_tile_distance_min(5376, door) <= 1)
                {
                    event_user(0);
                    return 1;
                }
                else
                {
                    with (door)
                    {
                        open_skill = other.object_index;
                        open_consume = other.parent;
                        interract_event = 7;
                        scr_delay_move_grid();
                        
                        with (o_floor_target)
                            alarm[2] = 1;
                    }
                    
                    event_user(15);
                }
            }
            else
            {
                audio_play_sound(snd_mouse_skill_denied, 3, 0);
            }
        }
        else if (scr_tile_distance_min(5376, door) <= 1)
        {
            event_user(0);
        }
        else
        {
            with (door)
            {
                open_skill = other.object_index;
                open_consume = other.parent;
                inside_preditor = true;
                interract_event = 6;
                scr_delay_move();
                
                with (o_floor_target)
                    alarm[2] = 1;
            }
            
            event_user(15);
        }
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
        return 0;
    }
}
