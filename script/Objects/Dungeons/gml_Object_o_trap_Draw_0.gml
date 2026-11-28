if (locate)
{
    image_alpha = lerp(image_alpha, 1, 0.1);
    diss = lerp(diss, 0, 0.1);
    
    if (global.GFX)
    {
        shader_set(sh_whiteblend);
        shader_set_uniform_f(white_col, diss);
    }
    
    draw_self();
    shader_reset();
    
    if (image_speed == 0)
    {
        if ((!is_disarm || interactiveAfterDisarm) && posgridTileIsFree)
            scr_highlight();
    }
}
