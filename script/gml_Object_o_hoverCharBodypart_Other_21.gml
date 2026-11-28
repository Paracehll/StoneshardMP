event_inherited();
var _offsetY = 0;
scr_draw_text_doublecolor(contentX + (contentWidth / 2), contentY, titlePartLeft, titlePartRight, titleColor, 16777215, 1, 0, textScale, global.f_digits);
_offsetY += titleHeight;
scr_hoversDrawLine(contentX, contentY + _offsetY, contentWidth, lineHeight, surfaceScale);
_offsetY += lineHeight;
scr_colorTextDraw(descriptionTextMap, contentX, contentY + _offsetY);
