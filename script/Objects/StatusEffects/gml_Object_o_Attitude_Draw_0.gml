if (is_draw || on_panel)
{
    if (select && !on_panel)
        draw_sprite(sprite_index, image_index, guiParent.x + guiLayoutOffsetX, guiParent.y + guiLayoutOffsetY);
    
    if (diss != 0)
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
    
    if (is_activate || hoverID != -4)
        draw_sprite_ext(s_skillhl, 0, x, y, 1, 1, 0, c_white, 0.085 * (1 + is_activate));
}

diss /= 1.25;
