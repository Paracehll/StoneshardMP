event_inherited();

with (owner)
{
    if (ds_map_find_value(Body_Parts_map, "rhand") > 50 && ds_map_find_value(Body_Parts_map, "lhand") > 50 && ds_list_empty(lock_turn) && !scr_instance_exists_in_list(5953) && is_flying)
    {
        scr_temp_incr_atr("EVS", 50, 1, id, id);
        scr_temp_incr_atr("CTA", 25, 1, id, id);
        
        if (state == "flee")
        {
            other.turn_count--;
            
            if (other.turn_count <= 0)
            {
                with (instance_create_depth(x, y, 0, o_bird_fake))
                {
                    sprite_index = other.sprite_index;
                    spriteShadow = other.spriteShadow;
                    direction = other.image_xscale * 180;
                    image_xscale = -sign(hspeed);
                    isFrameDirectionDepend = false;
                    image_speed = 1;
                }
                
                instance_destroy_enemy_not_execute();
                is_delete = true;
            }
        }
        else
        {
            other.turn_count = 2;
        }
    }
}
