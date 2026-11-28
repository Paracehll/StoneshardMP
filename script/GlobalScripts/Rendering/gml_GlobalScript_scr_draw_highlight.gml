function scr_draw_highlight(arg0, arg1, arg2 = 0, arg3 = false, arg4 = 1)
{
    if (!global.UI_is_on)
        exit;
    
    var _shaderHighlight = false;
    
    if (variable_instance_exists(id, "shaderHighlight"))
        _shaderHighlight = shaderHighlight;
    
    if (!_shaderHighlight && !sprite_exists(arg0))
        exit;
    
    var _check = true;
    
    if (arg3 != -1)
        _check = arg3 ? scr_hl_check_simple() : scr_hl_check();
    
    if (_check)
    {
        var _blendColor = -4;
        
        if (arg2 == 2)
            _blendColor = highlightInspectBlendColor;
        else if (arg2 == 1)
            _blendColor = highlightAttackBlendColor;
        else
            _blendColor = highlightBlendColor;
        
        if (_shaderHighlight)
            scr_drawSpriteHighlight(sprite_index, arg1, x, y, image_xscale, image_yscale, image_angle, _blendColor, 1 * arg4, 0.3 * arg4);
        else
            draw_sprite_ext(arg0, arg1, x, y, image_xscale, image_yscale, image_angle, _blendColor, 1 * arg4);
    }
}

function show_highlight(arg0 = 0)
{
    if (scr_check_keyboard_array(14))
        scr_draw_highlight(sprlight, 0, arg0, true);
    else
        scr_highlight();
}

function show_highlight_alt(arg0 = 0)
{
    if (global.attack_mode_on)
        arg0 = 1;
    
    if (instance_exists(highsign) && !position_meeting(mouse_x, mouse_y, id))
        scr_draw_highlight(sprlight, image_index, arg0, true, 0.3);
    else
        scr_highlight(sprlight, arg0);
}
