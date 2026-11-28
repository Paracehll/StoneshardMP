if (is_lock)
{
    scr_drawSpriteClipped(sprite_index, 1, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, 1, 1, 8421504);
    scr_drawSpriteClipped(7085, 0, x + (sprite_width / 2), y + (sprite_height / 2), guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
}
else if (is_open)
{
    scr_drawSpriteClipped(9558, 0, x - 2, y - 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
    scr_drawSpriteClipped(sprite_index, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
}
else if (can_learn)
{
    scr_drawSpriteClipped(sprite_index, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, 1, 1, itemsExist ? 16777215 : 8421504);
    
    if (itemsExist && scr_guiInteractiveStateExists(id, 4))
        scr_drawSpriteClipped(8257, current_time / 100, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
}
else
{
    scr_drawSpriteClipped(sprite_index, 1, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, 1, 1, 8421504);
}

if (enter)
    scr_drawSpriteClipped(2051, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, sprite_width, sprite_height, 16777215, 0.065);
