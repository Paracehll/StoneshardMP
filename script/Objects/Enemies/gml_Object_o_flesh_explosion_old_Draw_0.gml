draw_sprite_ext(s_shadow_medium, 0, x + 1, y + 7, 1, 1, 0, c_black, 0.4);

if (diss > 0)
{
    shader_set(sh_whiteblend);
    shader_set_uniform_f(white_col, diss);
    event_inherited();
    shader_reset();
    diss /= 1.15;
}
else
{
    event_inherited();
}
