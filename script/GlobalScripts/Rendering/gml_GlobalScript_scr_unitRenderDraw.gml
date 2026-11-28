function scr_unitRenderDraw(arg0, arg1 = true, arg2 = true)
{
    with (arg0)
    {
        if (isVisible)
        {
            if (isGround == 1)
                waterDrawState = 0;
            
            if (arg1)
                scr_draw_self_shadow(shadow_spr, draw_x, draw_y, shadow_scale, 0, shadow_spr_alpha * shadow_spr_alpha_multiplier, true);
            
            if (surfaceIndex == -1)
                scr_unitRenderDrawSprite(arg0);
            else
                scr_unitRenderDrawSurface(arg0);
            
            if (arg2)
                scr_draw_self_effect_wave();
        }
    }
}
