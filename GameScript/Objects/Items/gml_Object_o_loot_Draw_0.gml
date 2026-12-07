if (sprite_exists(sprite_index))
{
    if (speed == 0)
    {
        if (draw_shadow && isGround == 1)
            draw_sprite_ext(sprite_index, image_index, x + 1, y + 1, image_xscale, image_yscale, image_angle, c_black, min(0.4, image_alpha));
        
        if (draw_sprite_index)
        {
            if (shader_diss)
            {
                shader_set(sh_whiteblend);
                shader_set_uniform_f(white_col, shader_diss);
                draw_self();
                shader_reset();
                shader_diss /= 1.2;
            }
            else
            {
                draw_self();
                scr_draw_highlight_loot();
            }
        }
    }
    else
    {
        if (draw_shadow)
        {
            var _scale = ((y - targ_y) / 200) + 1;
            draw_sprite_ext(sprite_index, image_index, x + 1, max(y + 1, targ_y + 1), image_xscale * _scale, image_yscale * _scale, image_angle, c_black, min(0.4, image_alpha));
        }
        
        if (draw_sprite_index)
            draw_self();
    }
}
