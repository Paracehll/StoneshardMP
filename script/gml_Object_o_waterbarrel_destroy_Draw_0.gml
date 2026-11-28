if (global.GFX)
{
    shader_set(sh_whiteblend);
    
    if (diss > 0)
        shader_set_uniform_f(white_col, diss);
    else
        shader_set_uniform_f(white_col, 0);
}

draw_sprite_ext(sprite_index, image_index, x - (diss * 0.01), y - (diss * 0.01), image_xscale, image_yscale - ((diss * 0.05) / 30), image_angle, image_blend, image_alpha);
shader_reset();
diss /= 1.15;
