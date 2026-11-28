if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        if (jumpCoordsArray == -4)
        {
            if (scr_tile_distance_min(other.target, id) <= 2)
            {
                jumpCoordsArray = scr_get_back_tiles(id, other.target, 8);
            }
            else
            {
                var _jump = scr_tile_around_target(id, 7);
                
                if (array_length(_jump))
                    jumpCoordsArray = [x + _jump[0], y + _jump[1]];
            }
        }
        
        if (jumpCoordsArray != -4)
            scr_skill_set_animation(15962, "jump_start");
        
        scr_audio_play_at(1125);
    }
}

event_inherited();
