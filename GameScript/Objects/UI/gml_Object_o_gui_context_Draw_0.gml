if (alarm[0] < 0)
{
    height = lerp(height, size * yy, 0.4);
    var spr_shift = 36;
    draw_sprite(s_gui_context_topleft, 0, x - spr_shift - 13, y);
    draw_sprite(s_gui_context_topmid, 0, (x - spr_shift) + (width / 2), y);
    draw_sprite(s_gui_context_topright, 0, ((x + width) - spr_shift) + 13, y);
    var x_before = x - spr_shift;
    var x_after = (x - spr_shift) + (width / 2) + 19;
    var xscale = (width / 2) - 18;
    draw_sprite_ext(s_gui_context_top_line, 0, x_before, y, xscale, 1, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_top_line, 0, x_after, y, xscale, 1, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_mid_line_point, 0, x - spr_shift, y + 14, width + 1, max(1, (height - 6) / 3), 0, c_white, 1);
    draw_sprite_ext(s_gui_context_mid_line_left, 0, x - spr_shift - 13, y + 14, 1, max(1, (height - 6) / 3), 0, c_white, 1);
    draw_sprite_ext(s_gui_context_mid_line_right, 0, ((x + width) - spr_shift) + 13, y + 14, 1, max(1, (height - 6) / 3), 0, c_white, 1);
    draw_sprite_ext(s_gui_context_bot_line, 0, x_before, (y + height + 17) - (9 * (height > 0)), xscale, 1, 0, c_white, 1);
    draw_sprite_ext(s_gui_context_bot_line, 0, x_after, (y + height + 17) - (9 * (height > 0)), xscale, 1, 0, c_white, 1);
    draw_sprite(s_gui_context_botleft, 1, x - spr_shift - 13, (y + 17 + height) - (9 * (height > 0)));
    draw_sprite(s_gui_context_botmid, 1, (x - spr_shift) + (width / 2), (y + 17 + height) - (9 * (height > 0)));
    draw_sprite(s_gui_context_botright, 1, ((x + width) - spr_shift) + 13, (y + 17 + height) - (9 * (height > 0)));
}
