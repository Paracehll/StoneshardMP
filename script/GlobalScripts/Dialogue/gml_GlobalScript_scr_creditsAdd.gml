function scr_creditsAdd()
{
    var _list = argument[0];
    var _type = argument[1];
    var _contentArray = argument[2];
    var _spaceHeight = 0;
    var _map = __dsDebuggerMapCreate();
    var _height = 0;
    
    if (argument_count >= 4)
        _spaceHeight = argument[3];
    
    ds_map_add(_map, "type", _type);
    
    switch (_type)
    {
        case "sprite":
            var _sprite = _contentArray[0];
            ds_map_add(_map, "sprite", _sprite);
            _height = sprite_get_height(_sprite);
            break;
        
        case "titleText":
            var _title = _contentArray[0];
            var _text = _contentArray[1];
            var _titleSpaceHeight = 5;
            var _titleHeight = scr_stringGetHeight(_title, global.f_digits) + _titleSpaceHeight;
            var _textHeight = scr_stringGetHeightExt(_text, global.cameraWidth);
            ds_map_add(_map, "title", _title);
            ds_map_add(_map, "titleHeight", _titleHeight);
            ds_map_add(_map, "text", _text);
            _height = _titleHeight + _textHeight;
            break;
        
        case "spriteText":
            var _sprite = _contentArray[0];
            var _text = _contentArray[1];
            var _spriteSpaceHeight = 10;
            var _spriteHeight = sprite_get_height(_sprite) + _spriteSpaceHeight;
            var _textHeight = scr_stringGetHeightExt(_text, global.cameraWidth);
            ds_map_add(_map, "sprite", _sprite);
            ds_map_add(_map, "spriteHeight", _spriteHeight);
            ds_map_add(_map, "text", _text);
            _height = _spriteHeight + _textHeight;
            break;
        
        case "backersTitleText":
            var _title = _contentArray[0];
            var _leftText = _contentArray[1];
            var _rightText = _contentArray[2];
            var _titleSpaceHeight = 5;
            var _titleHeight = scr_stringGetHeight(_title, global.f_digits) + _titleSpaceHeight;
            var _leftTextHeight = scr_stringGetHeightExt(_leftText, global.cameraWidth);
            var _rightTextHeight = scr_stringGetHeightExt(_rightText, global.cameraWidth);
            var _textHeight = max(_leftTextHeight, _rightTextHeight);
            ds_map_add(_map, "title", _title);
            ds_map_add(_map, "titleHeight", _titleHeight);
            ds_map_add(_map, "leftText", _leftText);
            ds_map_add(_map, "rightText", _rightText);
            _height = _titleHeight + _textHeight;
            break;
        
        case "backersText":
            var _leftText = _contentArray[0];
            var _rightText = _contentArray[1];
            var _leftTextHeight = scr_stringGetHeightExt(_leftText, global.cameraWidth);
            var _rightTextHeight = scr_stringGetHeightExt(_rightText, global.cameraWidth);
            var _textHeight = max(_leftTextHeight, _rightTextHeight);
            ds_map_add(_map, "leftText", _leftText);
            ds_map_add(_map, "rightText", _rightText);
            _height = _textHeight;
            break;
    }
    
    ds_map_add(_map, "height", _height);
    ds_map_add(_map, "spaceHeight", _spaceHeight);
    ds_list_add(_list, _map);
    ds_list_mark_as_map(_list, ds_list_size(_list) - 1);
    return _height + _spaceHeight;
}
