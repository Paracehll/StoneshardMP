event_inherited();
var _offsetY = 0;
scr_drawText(contentX, contentY + _offsetY, title, 16777215, 0, 0, global.f_dmg, textScale);
_offsetY += titleHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
_offsetY += descriptionHeight;
