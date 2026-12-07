if (sprite_index == s_wormhole_rune_activate)
{
    if (coord_is_change)
    {
        with (target)
        {
            scr_animationCreate(x, y, 941, -y - 20, true, true);
            scr_shockwaveCreate(x - 1, y - 11, 70, 30);
        }
        
        alarm[2] = 16;
    }
    else
    {
        alarm[2] = 1;
    }
    
    scr_arcane_particles_spawn(13);
    image_speed = 0;
    visible = false;
}
else if (sprite_index != s_wormhole_rune_loop)
{
    sprite_index = s_wormhole_rune_loop;
    scr_set_lt();
}
