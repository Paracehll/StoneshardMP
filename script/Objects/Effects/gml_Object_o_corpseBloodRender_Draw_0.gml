with (owner)
{
    blooddiss /= 1.1;
    
    if (blood_ext && !is_rotten && isGround == 1)
        draw_sprite_ext(blood_spr, index, x, y + 4, bsx * (1 - blooddiss), 1 - blooddiss, 0, image_blend, (1 - blooddiss) * image_alpha);
    
    if (blood_ext && !is_rotten && isGround == 0)
    {
        if (blood_spr == 2058)
            draw_sprite_ext(s_bloodpuddle_onwater, current_time / 110, x, y + 4, bsx, 1, 0, image_blend, image_alpha);
    }
}
