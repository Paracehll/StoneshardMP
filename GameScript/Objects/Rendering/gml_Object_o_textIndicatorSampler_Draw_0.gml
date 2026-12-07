draw_self();
draw_set_alpha(0.25);
draw_set_color(c_red);
draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
draw_set_color(c_white);
draw_set_alpha(1);
scr_drawBG(x, y, 1, 1, 16777215, 1);
scr_drawText(x, y + 50, "SPRITE NAME: " + sprite_get_name(sprite_index) + "\n\n" + "INDICATOR OFFSET: [" + string(indicatorOffset[0]) + ", " + string(indicatorOffset[1]) + "]" + "\n" + "TEXT OFFSET: [" + string(textOffset[0]) + ", " + string(textOffset[1]) + "]", 16777215, 1, 1);
