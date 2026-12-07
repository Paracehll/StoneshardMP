function scr_npc_change_animation_idle()
{
    if (animation_CD > 0)
        animation_CD--;
    
    if (animation_CD == 0)
    {
        if (argument_count > 1)
            animation_CD = argument[1];
        else
            animation_CD = irandom_range(15, 20);
        
        work_spr = argument[0];
        
        if (sprite_index != work_spr)
        {
            sprite_index = work_spr;
            spr = sprite_index;
            scr_set_hl();
            is_life = false;
            image_speed = 1;
            return true;
        }
    }
    
    return false;
}
