var _textWidth = scr_stringGetWidthExt(help, global.cameraWidth / 3, global.f_dmg, 0.5);
var _textHeight = scr_stringGetHeightExt(help, global.cameraWidth / 3, global.f_dmg, 0.5);
var _textX = global.cameraX + (global.cameraWidth / 2);
var _textY = (global.cameraY + global.cameraHeight) - 10;
scr_drawTextExt(_textX, _textY, help, 16777215, _textWidth, 1, 2);
