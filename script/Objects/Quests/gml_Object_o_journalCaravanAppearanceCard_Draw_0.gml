if (name != "N/A")
{
    var _textWidth = scr_stringGetWidthExt(name, guiWidth);
    var _textHeight = scr_stringGetHeightExt(name, guiWidth);
    var _textX = x + (guiWidth / 2);
    var _textY = y + ((nameMaxHeight - _textHeight) / 2);
    scr_drawTextClippedExt(_textX, _textY, name, _textHeight, guiVisibleAreaBorderTop, guiVisibleAreaBorderBottom, guiWidth, 16777215, global.f_dmg, -1, 1);
}

var _frameX, _frameY;

if (frameSpriteIndex != -1)
{
    _frameX = x;
    _frameY = y + nameMaxHeight;
    scr_drawSpriteClipped(frameSpriteIndex, 0, _frameX, _frameY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
}

if (!isPlaceholder)
{
    if (active)
        scr_drawSpriteClipped(frameSpriteIndexActive, 0, _frameX, _frameY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
    else
        scr_drawSpriteClipped(frameSpriteIndex, 0, _frameX, _frameY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
    
    if (appearanceSpriteIndex == -1)
        scr_drawSpriteClipped(9006, 0, _frameX + 2, _frameY + 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
    
    if (highlightAlpha > 0)
        scr_drawSpriteClipped(2051, 0, _frameX + 2, _frameY + 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, frameSpriteWidth - 4, frameSpriteHeight - 4, 16777215, 0.05 * highlightAlpha);
    
    highlightAlpha = scr_approach(highlightAlpha, 1 * enter, 0.25);
    
    if (appearanceSpriteIndex != -1)
        scr_drawSpriteClipped(appearanceSpriteIndex, 0, _frameX + 2, _frameY + 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
}
