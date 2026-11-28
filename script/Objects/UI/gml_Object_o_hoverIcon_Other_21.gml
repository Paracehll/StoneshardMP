event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX + (contentWidth / 2), contentY, title, 16777215, contentWidth, 1, 0, global.f_digits, textScale);
_offsetY += titleHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
_offsetY += descriptionHeight;
