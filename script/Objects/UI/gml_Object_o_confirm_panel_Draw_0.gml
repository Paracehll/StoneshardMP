draw_self();

if (drawText)
{
    var _textX = x + contentAreaX + (contentAreaWidth / 2);
    var _textY = y + contentAreaY + (contentAreaHeight / 2);
    
    if (drawAddText)
    {
        var _textHeight = scr_stringGetHeightExt(text, contentAreaWidth, global.f_digits);
        var _addTextHeight = scr_stringGetHeightExt(addText, contentAreaWidth);
        scr_drawTextExt(_textX, _textY + (_textHeight / 2), addText, addTextColor, contentAreaWidth, 1, 1);
        _textY -= (_addTextHeight / 2);
    }
    
    scr_drawTextExt(_textX, _textY, text, textColor, contentAreaWidth, 1, 1, global.f_digits);
}
