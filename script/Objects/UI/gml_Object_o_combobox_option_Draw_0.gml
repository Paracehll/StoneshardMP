if (enter)
    draw_sprite_ext(sprite_index, image_index, x + 1, y, image_xscale - 2, image_yscale, image_angle, image_blend, 0.15);

scr_drawText(x + 3, y, ds_list_find_value(combobox.optionsNamesList, optionIndex), selected ? 16777215 : make_colour_rgb(149, 121, 106));
