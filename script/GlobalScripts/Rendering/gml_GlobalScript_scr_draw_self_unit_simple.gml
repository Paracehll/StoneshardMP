function scr_draw_self_unit_simple()
{
    image_angle = 0;
    is_life = false;
    
    if (diss > 0)
    {
        shader_set(sh_whiteblend);
        shader_set_uniform_f(white_col, diss);
        draw_self();
        shader_reset();
        diss /= 1.15;
    }
    else
    {
        draw_self();
        scr_draw_highlight(sprlight, image_index, 1);
    }
}
