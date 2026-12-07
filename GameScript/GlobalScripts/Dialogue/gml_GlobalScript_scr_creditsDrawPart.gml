function scr_creditsDrawPart(arg0, arg1, arg2, arg3)
{
    var _type = ds_map_find_value(arg0, "type");
    
    switch (_type)
    {
        case "sprite":
            var _sprite = ds_map_find_value(arg0, "sprite");
            var _spriteOffsetY = sprite_get_yoffset(_sprite);
            draw_sprite_ext(_sprite, 0, arg1, arg2 + _spriteOffsetY, 1, 1, 0, c_white, arg3);
            
            if (_sprite == 7120)
                scr_drawText(arg1, arg2, ds_list_find_value(global.button_hover, 73), 16777215, 1, 0, global.f_dmg, 0.5, arg3);
            
            break;
        
        case "titleText":
            var _title = ds_map_find_value(arg0, "title");
            var _text = ds_map_find_value(arg0, "text");
            var _titleHeight = ds_map_find_value(arg0, "titleHeight");
            scr_drawText(arg1, arg2, _title, 16777215, 1, 0, global.f_digits, 0.5, arg3);
            scr_drawTextExt(arg1, arg2 + _titleHeight, _text, make_colour_rgb(149, 121, 106), global.cameraWidth, 1, 0, global.f_dmg, 0.5, -1, arg3);
            break;
        
        case "spriteText":
            var _sprite = ds_map_find_value(arg0, "sprite");
            var _spriteHeight = ds_map_find_value(arg0, "spriteHeight");
            var _text = ds_map_find_value(arg0, "text");
            var _spriteOffsetY = sprite_get_yoffset(_sprite);
            draw_sprite_ext(_sprite, 0, arg1, arg2 + _spriteOffsetY, 1, 1, 0, c_white, arg3);
            scr_drawTextExt(arg1, arg2 + _spriteHeight, _text, make_colour_rgb(149, 121, 106), global.cameraWidth, 1, 0, global.f_dmg, 0.5, -1, arg3);
            break;
        
        case "backersTitleText":
            var _title = ds_map_find_value(arg0, "title");
            var _titleHeight = ds_map_find_value(arg0, "titleHeight");
            var _leftText = ds_map_find_value(arg0, "leftText");
            var _rightText = ds_map_find_value(arg0, "rightText");
            var _textOffset = 100;
            scr_drawText(arg1, arg2, _title, 16777215, 1, 0, global.f_digits, 0.5, arg3);
            scr_drawTextExt(arg1 - _textOffset, arg2 + _titleHeight, _leftText, make_colour_rgb(149, 121, 106), global.cameraWidth, 1, 0, global.f_dmg, 0.5, -1, arg3);
            scr_drawTextExt(arg1 + _textOffset, arg2 + _titleHeight, _rightText, make_colour_rgb(149, 121, 106), global.cameraWidth, 1, 0, global.f_dmg, 0.5, -1, arg3);
            break;
        
        case "backersText":
            var _leftText = ds_map_find_value(arg0, "leftText");
            var _rightText = ds_map_find_value(arg0, "rightText");
            var _textOffset = 100;
            scr_drawTextExt(arg1 - _textOffset, arg2, _leftText, make_colour_rgb(149, 121, 106), global.cameraWidth, 1, 0, global.f_dmg, 0.5, -1, arg3);
            scr_drawTextExt(arg1 + _textOffset, arg2, _rightText, make_colour_rgb(149, 121, 106), global.cameraWidth, 1, 0, global.f_dmg, 0.5, -1, arg3);
            break;
    }
}
