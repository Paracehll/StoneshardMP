var _textX = x + textSpaceX;
var _textY = y + textSpaceY;

if (enter && is_activate)
    draw_self();

scr_colorTextDraw(colorTextMap, _textX, _textY, 0, 0, 0, textAlpha);

if (dangerLevel)
    scr_dungeonDangerDraw(_textX + textWidth + 4, _textY + (textHeight / 2), dangerLevel, 2, 1, textAlpha);
