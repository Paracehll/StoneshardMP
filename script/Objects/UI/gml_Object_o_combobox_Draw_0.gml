if (text != "N/A")
    scr_drawText(x - textOffsetX, y + textOffsetY, text, make_colour_rgb(149, 121, 106));

scr_drawSpriteClipped(sprite_index, image_index, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale, image_yscale, bgColor);
scr_drawSpriteClipped(sprite_index, image_index, x + 1, y + 1, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale - 2, image_yscale - 2, borderColor);
scr_drawSpriteClipped(sprite_index, image_index, x + 2, y + 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale - 4, image_yscale - 4, bgColor);
scr_drawText(x + 5, y + 2, ds_list_find_value(optionsNamesList, optionIndex));
