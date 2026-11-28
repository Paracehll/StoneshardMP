function scr_globalmapGetDangerTextData(arg0, arg1 = false)
{
    var _text = "";
    var _color = -4;
    
    if (arg0 == 1)
    {
        _text = "֎";
        
        if (arg1)
            _color = "~lg~";
        else
            _color = make_colour_rgb(114, 222, 142);
    }
    else if (arg0 == 2)
    {
        _text = "֎֎";
        
        if (arg1)
            _color = "~y~";
        else
            _color = make_color_rgb(246, 187, 21);
    }
    else if (arg0 == 3)
    {
        _text = "֎֎֎";
        
        if (arg1)
            _color = "~r~";
        else
            _color = make_colour_rgb(158, 27, 49);
    }
    else if (arg0 == 4)
    {
        _text = "֎֎֎֎";
        
        if (arg1)
            _color = "~r~";
        else
            _color = make_colour_rgb(158, 27, 49);
    }
    
    return [_text, _color];
}
