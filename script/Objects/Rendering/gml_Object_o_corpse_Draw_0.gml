if (!sprite_exists(sprite_index))
    exit;

if (sprite_index_draw)
{
    xx = lerp(xx, x, 0.4);
    yy = lerp(yy, y, 0.4);
    
    if (diss > 0)
    {
        shader_set(sh_whiteblend);
        shader_set_uniform_f(white_col, diss);
        draw_sprite_ext(sprite_index, image_index, xx, yy, image_xscale, image_yscale - ((diss * 0.05) / 30), image_angle, image_blend, image_alpha);
        shader_reset();
        diss /= 1.15;
    }
    else
    {
        draw_sprite_ext(sprite_index, image_index, xx, yy, image_xscale, image_yscale - ((diss * 0.05) / 30), image_angle, image_blend, image_alpha);
        diss = 0;
    }
}

event_inherited();
