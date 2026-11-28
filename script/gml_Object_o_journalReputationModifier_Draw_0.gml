scr_drawSpriteClipped(frameSpriteIndex, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
scr_drawSpriteClipped(modifierSpriteIndex, modifierImageIndex, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);

if (hoverID != -4)
    scr_drawSpriteClipped(sprite_index, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, 1, 1, 16777215, 0.065);

if (stageNumber != -1)
    scr_drawSpriteClipped(stageSpriteIndex, stageNumber - 1, (x - sprite_xoffset) + sprite_width + 1, (y - sprite_yoffset) + sprite_height, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
