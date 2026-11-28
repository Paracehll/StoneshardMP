if (children == -4)
{
    if (slot != "NA")
    {
        if (slot == "arrow" || slot == "bolt" || slot == "sling_ammo")
            draw_sprite_ext(s_bgquiver, 0, x, y, image_xscale, image_yscale, image_angle, c_white, 0.9);
        else
            draw_sprite_ext(bgs, 0, x, y, image_xscale, image_yscale, image_angle, c_white, 0.9);
    }
    
    if (subframe_alpha > 0)
        draw_sprite_ext(bgs, subframe_index, x, y, image_xscale, image_yscale, image_angle, c_white, subframe_alpha);
    
    if (wound_block)
    {
        draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, c_red, 0.2);
        draw_sprite(s_ico_wounded, 0, (x + sprite_width) - sprite_get_width(s_ico_wounded) - 1, y + 1);
    }
}

if (!instance_exists(o_gui_context))
    subframe_alpha /= 1.25;
