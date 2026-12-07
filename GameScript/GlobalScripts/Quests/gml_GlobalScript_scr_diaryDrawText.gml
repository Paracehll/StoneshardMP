function scr_diaryDrawText(arg0, arg1, arg2)
{
    var _squareWidth = 8;
    var _color = 16777215;
    var _colorShadow = 0;
    var _floorEffectImageIndex = floor(effectImageIndex);
    var _previousFont = draw_get_font();
    
    if (!effectFinished)
    {
        var _startWidth = sprite_get_width(s_diaryEffectStartBG);
        var _middleWidth = sprite_get_width(s_diaryEffectMiddleBG);
        var _textWidth = scr_stringGetWidth(arg0, global.f_digits) + _squareWidth;
        var _textHeight = scr_stringGetHeight(arg0, global.f_digits);
        var _effectOffsetY = _textHeight / 2;
        var _middleScaleX = _textWidth / _middleWidth;
        
        if (_floorEffectImageIndex == 5)
        {
            if (!audioPlayed)
            {
                audio_play_sound(snd_quest_update, 4, 0);
                audioPlayed = true;
            }
            
            squareFrame = 1;
            _color = make_color_rgb(246, 187, 21);
            _colorShadow = 16777215;
        }
        
        draw_sprite_ext(s_diaryEffectStartBG, effectImageIndex, arg1 - _startWidth, arg2 + _effectOffsetY, 1, 1, 0, c_white, 1);
        draw_sprite_ext(s_diaryEffectMiddleBG, effectImageIndex, arg1, arg2 + _effectOffsetY, _middleScaleX, 1, 0, c_white, 1);
        draw_sprite_ext(s_diaryEffectEndBG, effectImageIndex, arg1 + (_middleWidth * _middleScaleX), arg2 + _effectOffsetY, 1, 1, 0, c_white, 1);
        draw_sprite(s_diaryEffectParticles1, effectImageIndex, arg1, arg2 + _effectOffsetY);
        draw_sprite(s_diaryEffectParticles2, effectImageIndex, arg1 + (_textWidth / 2), arg2 + _effectOffsetY);
        draw_sprite(s_diaryEffectParticles3, effectImageIndex, arg1 + _textWidth, arg2 + _effectOffsetY);
        
        if (effectImageIndex >= effectImageNumber)
            effectFinished = true;
        else
            effectImageIndex += effectImageSpeed;
    }
    
    draw_sprite_ext(s_diarySquareIcon, 1, arg1 + 1, arg2 + 8, 1, 1, 0, _colorShadow, alpha);
    draw_sprite_ext(s_diarySquareIcon, squareFrame, arg1, arg2 + 7, 1, 1, 0, _color, alpha);
    draw_set_font(global.f_digits);
    draw_set_alpha(alpha);
    draw_set_color(_colorShadow);
    draw_text_transformed(arg1 + _squareWidth + 1, arg2 + 1, arg0, 0.5, 0.5, 0);
    draw_set_color(_color);
    draw_text_transformed(arg1 + _squareWidth, arg2, arg0, 0.5, 0.5, 0);
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_font(_previousFont);
    destroy = _floorEffectImageIndex > 5;
}
