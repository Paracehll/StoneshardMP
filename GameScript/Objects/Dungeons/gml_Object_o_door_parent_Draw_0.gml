scr_draw_self_stuff();
scr_draw_self_effect_hit();

if (mask_index != s_empty)
{
    if (alarm[1] <= 0)
        scr_highlight_ext(sprlight, global.attack_mode_on);
}
