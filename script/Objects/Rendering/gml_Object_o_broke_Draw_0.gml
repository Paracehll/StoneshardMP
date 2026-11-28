if (global.GFX)
{
    shader_set(sh_whiteblend);
    shader_set_uniform_f(white_col, shine);
}

if (draw_shadow)
    scr_shadow(2);

shader_reset();
shine /= 1.2;
