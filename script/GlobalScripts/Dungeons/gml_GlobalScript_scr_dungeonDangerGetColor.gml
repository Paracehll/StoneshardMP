function scr_dungeonDangerGetColor(arg0)
{
    var _color = 16777215;
    
    switch (arg0)
    {
        case 1:
            _color = make_colour_rgb(114, 222, 142);
            break;
        
        case 2:
            _color = make_color_rgb(246, 187, 21);
            break;
        
        case 3:
            _color = make_color_rgb(158, 55, 27);
            break;
        
        case 4:
            _color = make_colour_rgb(158, 27, 49);
            break;
        
        case 5:
            _color = make_colour_rgb(158, 27, 49);
            break;
    }
    
    return _color;
}
