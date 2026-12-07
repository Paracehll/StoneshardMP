function scr_npc_change_animation(arg0, arg1 = 1, arg2 = 1, arg3 = -4)
{
    if (sprite_exists(arg0) && (sprite_index != arg0 || image_speed != arg1))
    {
        if (sprite_index != arg0)
        {
            sprite_index = arg0;
            spr = arg0;
            scr_set_hl();
        }
        
        is_life = false;
        image_speed = arg1;
        image_xscale = arg2;
        image_index = 0;
        
        if (arg3 != -4)
            scr_audio_play_at(arg3);
        
        return true;
    }
    
    return false;
}
