function scr_draw_self_unit()
{
    scr_draw_self_shadow(shadow_spr, draw_x, draw_y, shadow_scale, 0, 0.4, true);
    scr_draw_self_regular();
    scr_draw_self_effect_hit();
    scr_draw_self_effect_highlight();
    scr_draw_self_effect_wave();
}
