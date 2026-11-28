if (hoverID != -4)
    draw_self();

if (drawHeader)
    scr_drawText(x + 2, y - 2, ds_list_find_value(global.button_hover, 79), 16777215, 0, 2);

scr_drawText(x + 2, y + (image_yscale / 2), text, make_color_rgb(242, 141, 49), 0, 1);
