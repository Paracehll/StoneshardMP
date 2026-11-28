if (instance_exists(o_player))
{
    var _previousFont = draw_get_font();
    draw_set_font(global.f_dmg);
    var sep = 20;
    var w = 700;
    draw_sprite(s_dialog_cloud, current_time / 200, o_player.draw_x + 5, o_player.draw_y - 30);
    draw_sprite_ext(s_point, 0, xx, yy, sprite_width, sprite_height, 0, make_color_rgb(27, 25, 38), 1);
    draw_sprite(s_portret_frame, 0, xx + 29, yy + 29);
    draw_sprite(o_player.avatar, 0, xx + 31, yy + 31);
    
    if (string_counter <= string_length(text[number]))
        string_counter += 1.5;
    
    speaker_col = make_color_rgb(209, 210, 184);
    var shift = scr_font_shift();
    scr_draw_text_ext_transformed_shadow(xx + 72, yy + 32 + shift, o_player.name, 0.5, 0.5, 0, speaker_col, sep, w);
    
    if (string_char_at(text[number], 1) != "*")
        scr_draw_text_ext_transformed_shadow(xx + 81, yy + 47 + shift, string_copy(text[number], 1, string_counter), 0.5, 0.5, 0, text_col, sep, w);
    else
        scr_draw_text_ext_transformed_shadow(xx + 81, yy + 47 + shift, string_copy(text[number], 1, text_col_norrator), 0.5, 0.5, 0, text_col, sep, w);
    
    scr_contract_buttons_draw();
    draw_sprite(sprite_index, 0, xx, yy);
    draw_set_font(_previousFont);
}
