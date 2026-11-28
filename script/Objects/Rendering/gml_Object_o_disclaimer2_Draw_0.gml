var _x = global.cameraWidth / 2;
var _y = (global.cameraHeight / 2) - (height / 2);
var _offsetY = 0;
scr_drawTextExt(_x, _y, topText, 16777215, textWidth, 1, 0, global.f_digits);
_offsetY += (topTextHeight + textSpace);
draw_sprite(iconSprite, iconImageIndex, _x + (iconWidth / 2), _y + _offsetY + 10);
_offsetY += (iconHeight + textSpace);
scr_drawTextExt(_x, _y + _offsetY, bottomText, 16777215, textWidth, 1, 0, global.f_digits);
iconImageIndex += iconImageSpeed;
