if (global.UI_is_on)
{
    var _font = draw_get_font();
    draw_set_font(global.f_dmg);
    scr_draw_text_transformed_shadow(mouse_x + 13 + 5, mouse_y + 13, ds_list_find_value(global.other_hover, 48), 0.5, 0.5, 0, make_color_rgb(159, 12, 12));
    draw_set_font(_font);
}
