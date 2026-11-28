draw_sprite_ext(s_hangman03_03_shadow, 0, bbox_left + 68, bbox_top + 86, 1, 1, 3 * sin(current_time / 500), c_white, 1);
draw_sprite(s_hangman03, 1, x, y);
draw_sprite(s_hangman03, 0, x, y);
draw_sprite_ext(s_hangman03_03, 0, bbox_left + 38, bbox_top + 31, 1, 1, 3 * sin(current_time / 500), c_white, 1);
