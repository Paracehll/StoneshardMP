event_inherited();

if (active)
{
    var _textOffsetX = 4;
    var _textOffsetY = image_yscale / 2;
    scr_drawText(x + _textOffsetX, y + _textOffsetY, attributeName, attributeColor, 0, 1, global.f_digits);
    scr_drawText((x + textAreaWidth) - _textOffsetX, y + _textOffsetY, attributeValue, 16777215, 2, 1, global.f_digits);
}
