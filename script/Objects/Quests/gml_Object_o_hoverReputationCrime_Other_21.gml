event_inherited();
var _offsetY = 0;
scr_drawTextExt(contentX, contentY, title, 16777215, contentWidth, 0, 0, global.f_digits, textScale);
_offsetY += titleHeight;
scr_drawText(contentX, contentY + _offsetY, type, typeColor, 0, 0, global.f_dmg, textScale);
_offsetY += typeHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
