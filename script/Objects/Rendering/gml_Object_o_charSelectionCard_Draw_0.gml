scr_drawCharCard(x, y, 6802, avatarSprite, name, class, textAreaWidth, textAreaHeight, textAreaSpace, true, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);

if (disabled)
    scr_drawSpriteClipped(2051, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale, image_yscale, 0, 0.5);

if (enter || selected)
    scr_drawSpriteClipped(2051, 0, x + 1, y + 1, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, image_xscale - 2, image_yscale - 2, 16777215, 0.05);

if (selected)
    scr_drawSpriteClipped(6804, 0, x - 1, y - 1, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
