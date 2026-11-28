event_inherited();

if (active)
{
    var _textOffsetX = 2;
    var _textOffsetY = image_yscale / 2;
    var _textSizeArray = scr_draw_text_doublecolor(x + _textOffsetX, y + _textOffsetY, attributeName + scr_actionsLogGetSymbol("colon") + scr_actionsLogGetSpace(), attributeValue, make_colour_rgb(149, 121, 106), 16777215, 0, 1, 0.5, global.f_digits, true);
    
    if (attributeValue)
        scr_drawIndicator(x + _textSizeArray[0] + 8, y + _textOffsetY);
}
