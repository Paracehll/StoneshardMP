scr_draw_self_stuff();
scr_draw_self_effect_hit();

if (can_broke && global.attack_mode_on)
    scr_highlight_ext(sprlight, true);
