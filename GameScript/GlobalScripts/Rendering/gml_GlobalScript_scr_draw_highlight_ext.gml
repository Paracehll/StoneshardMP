function scr_draw_highlight_ext(arg0, arg1, arg2 = 0, arg3 = false, arg4 = 1, arg5, arg6, arg7, arg8)
{
    if (!global.UI_is_on)
        exit;
    
    var _check = arg3 ? scr_hl_check_simple() : scr_hl_check();
    var _aoeZone = collision_point(x, y, o_skill_aoe_zone, 0, 0);
    
    if (instance_exists(_aoeZone))
        _aoeZone = _aoeZone.visible;
    
    if (_check || _aoeZone || position_meeting(x, y, o_skill_tile_indicator))
    {
        var _shaderHighlight = false;
        
        if (variable_instance_exists(id, "shaderHighlight"))
            _shaderHighlight = shaderHighlight;
        
        if (!_shaderHighlight && !sprite_exists(arg0))
            exit;
        
        var _blendColor = -4;
        
        if (arg2 == 2)
            _blendColor = highlightInspectBlendColor;
        else if (arg2 == 1)
            _blendColor = highlightAttackBlendColor;
        else
            _blendColor = highlightBlendColor;
        
        if (_shaderHighlight)
            scr_drawSpriteHighlight(sprite_index, arg1, stX, stY, stScaleX, stScaleY, image_angle, _blendColor, 1 * arg4, 0.3 * arg4, arg5, arg6, arg7, arg8);
        else
            draw_sprite_ext(arg0, arg1, stX, stY, stScaleX, stScaleY, image_angle, _blendColor, 1 * arg4);
    }
}
