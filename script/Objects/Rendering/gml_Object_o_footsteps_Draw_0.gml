if (diss > 0.01)
{
    shader_set(sh_whiteblend);
    shader_set_uniform_f(white_col, diss);
    draw_self();
    shader_reset();
}
else
{
    draw_self();
}
