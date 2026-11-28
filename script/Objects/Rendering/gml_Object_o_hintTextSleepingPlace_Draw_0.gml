var _iconX = x + iconOffsetX;
var _iconY = y + iconOffsetY + ((guiHeight - iconHeight) / 2);
var _textX = x + iconWidth + iconSpace + (textWidth / 2);
var _textY = y + (guiHeight / 2);
draw_sprite(icon, 0, _iconX, _iconY);
scr_drawTextExt(_textX, _textY, text, make_colour_rgb(114, 222, 142), maxTextWidth, 1, 1);
