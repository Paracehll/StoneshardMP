function scr_dialog_get_name_color(arg0, arg1 = -1)
{
    var _color = 16777215;
    
    if (arg1 == -1)
        arg1 = arg0.avatar;
    
    var _avatarColor = scr_dialog_get_name_color_by_avatar(arg1);
    
    if (_avatarColor == -4)
    {
        if (instance_is(arg0, 5376))
            _avatarColor = make_color_rgb(167, 205, 141);
        else
            _avatarColor = make_color_rgb(205, 195, 141);
    }
    
    _color = _avatarColor;
    return _color;
}

function scr_dialog_get_name_color_by_avatar(arg0)
{
    switch (arg0)
    {
        case 6774:
            return make_color_rgb(134, 163, 144);
        
        case 6772:
        case 6773:
            return make_color_rgb(209, 210, 184);
        
        case 6775:
        case 7172:
            return make_color_rgb(172, 149, 119);
        
        case 6777:
        case 6770:
            return make_color_rgb(139, 100, 138);
        
        case 6776:
            return make_color_rgb(136, 166, 187);
    }
    
    return -4;
}
