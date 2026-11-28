function scr_draw_highlight_loot()
{
    var _signHighlight = false;
    var _hasOwner = scr_inv_atr("HasOwner") == UnknownEnum.Value_1;
    
    if (instance_exists(highsign))
        _signHighlight = highsign.hover;
    
    if (_signHighlight)
        scr_draw_highlight(sprlight, image_index, _hasOwner, true);
    else if (in_focus)
        scr_highlight(sprlight, _hasOwner);
}

enum UnknownEnum
{
    Value_1 = 1
}
