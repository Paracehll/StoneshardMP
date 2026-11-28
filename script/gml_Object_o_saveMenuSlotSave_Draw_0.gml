scr_drawSpriteClipped(sprite_index, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);

if (previewSprite != -1)
    scr_drawSpriteClipped(previewSprite, 0, x + previewX, y + previewY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, 0.25, 0.25);

var _locationHeight = scr_stringGetHeightExt(location, locationWidthMax, global.f_digits, 0.5, locationSep);
var _titleHeight = scr_stringGetHeight(title);
var _dateTimeHeight = scr_stringGetHeight(dateTime);
scr_drawTextClippedExt(x + textX, y + textY, location, _locationHeight, guiVisibleAreaBorderTop, guiVisibleAreaBorderBottom, locationWidthMax, 16777215, global.f_digits, locationSep);
scr_drawTextClipped(x + textX, (y + textY + 53) - _dateTimeHeight - _titleHeight, title, _titleHeight, guiVisibleAreaBorderTop, guiVisibleAreaBorderBottom, make_colour_rgb(149, 121, 106));
scr_drawTextClipped(x + textX, (y + textY + 53) - _dateTimeHeight, dateTime, _dateTimeHeight, guiVisibleAreaBorderTop, guiVisibleAreaBorderBottom, make_colour_rgb(149, 121, 106));
scr_drawSpriteClipped(6800, 0, x + avatarX, y + avatarY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
scr_drawSpriteClipped(avatarSprite, 0, x + avatarX + 2, y + avatarY + 2, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
