event_inherited();

if (is_full_destroy || is_corpse_spawn)
{
    with (corpse)
    {
        if (other.sprite_index == s_bats_sleep)
        {
            delete_collision = false;
            scr_collision_add_enemy(o_controller.newgrid, x div 26, y div 26);
            
            repeat (3)
            {
                y = scr_round_cell(y + 26) + 13;
                
                if (!scr_pat_prototype(x, y))
                    break;
            }
        }
        
        can_resurrect = false;
        image_speed = 1;
        isAnimationLoop = false;
        isAnimationDisableLt = true;
    }
}
