function scr_actionsLogGetItemColorTag(arg0)
{
    var _colorTag = "~w~";
    
    if (arg0 == make_colour_rgb(89, 219, 76))
        _colorTag = "~unc~";
    else if (arg0 == make_colour_rgb(76, 127, 255))
        _colorTag = "~rare~";
    else if (arg0 == make_colour_rgb(255, 183, 43))
        _colorTag = "~epic~";
    else if (arg0 == make_colour_rgb(130, 72, 88))
        _colorTag = "~cursed~";
    else if (arg0 == make_colour_rgb(130, 72, 188))
        _colorTag = "~unique~";
    else if (arg0 == make_colour_rgb(229, 193, 85))
        _colorTag = "~treasure~";
    else if (arg0 == make_colour_rgb(158, 27, 49))
        _colorTag = "~bottleR~";
    else if (arg0 == make_colour_rgb(14, 215, 142))
        _colorTag = "~bottleG~";
    
    return _colorTag;
}
