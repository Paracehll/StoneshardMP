function scr_journalTitleCreate(arg0, arg1, arg2, arg3 = -4)
{
    var _height = 0;
    var _iconX = 0;
    var _iconY = 0;
    var _iconWidth = 0;
    var _iconHeight = 0;
    var _textX = 0;
    var _textY = 0;
    var _textWidth = 0;
    var _textHeight = 0;
    var _spaceSize = 2;
    var _title = scr_guiCreateSimple(arg0, 6743, arg0.depth - 1);
    
    if (arg3 != -4)
    {
        _iconWidth = sprite_get_width(arg3) + _spaceSize;
        _iconHeight = sprite_get_height(arg3);
    }
    
    _textWidth = arg1 - _iconWidth - (_spaceSize * 2);
    _textHeight = scr_stringGetHeightExt(arg2, _textWidth, global.f_digits, 0.5, _title.textSep);
    _iconX = _spaceSize;
    _iconY = _spaceSize + (_textHeight / 2);
    _textX = _iconX + _iconWidth;
    _textY = _spaceSize;
    _height = _textHeight;
    
    with (_title)
    {
        icon = arg3;
        iconX = _iconX;
        iconY = _iconY;
        iconWidth = _iconWidth;
        iconHeight = _iconHeight;
        text = arg2;
        textX = _textX;
        textY = _textY;
        textWidth = _textWidth;
        textHeight = _textHeight;
        _height += lineHeight;
        image_xscale = arg1;
        image_yscale = _height;
        scr_guiSizeUpdate(id, arg1, _height);
    }
    
    return _title;
}
