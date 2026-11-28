function scr_npc_change_sprite_idle(arg0 = idle_spr)
{
    sprite_index = arg0;
    image_speed = 0;
    image_index = 0;
    is_life = true;
    
    if (spr != sprite_index)
    {
        scr_set_hl();
        spr = sprite_index;
    }
}
