var _squareWidth = 8 * squareDraw;
var _floorEffectImageIndex = floor(effectImageIndex);
var _color = textColor;
var _colorShadow = textColorShadow;
var _alpha = image_alpha * alphaMultiplier;
var _previousFont = draw_get_font();

if (!effectFinished)
{
    var _startWidth = sprite_get_width(s_diaryEffectStartBG);
    var _middleWidth = sprite_get_width(s_diaryEffectMiddleBG);
    var _textWidth = scr_stringGetWidth(text, global.f_digits) + _squareWidth;
    var _textHeight = scr_stringGetHeight(text, global.f_digits);
    var _effectOffsetY = _textHeight / 2;
    var _middleScaleX = _textWidth / _middleWidth;
    
    if (_floorEffectImageIndex == 5)
    {
        if (audio != -4)
        {
            audio_play_sound(audio, 4, 0);
            audio = -4;
        }
        
        squareFrame = 1;
        _color = make_color_rgb(246, 187, 21);
        _colorShadow = 16777215;
    }
    
    draw_sprite_ext(s_diaryEffectStartBG, effectImageIndex, x - _startWidth, y + _effectOffsetY, 1, 1, 0, c_white, 1);
    draw_sprite_ext(s_diaryEffectMiddleBG, effectImageIndex, x, y + _effectOffsetY, _middleScaleX, 1, 0, c_white, 1);
    draw_sprite_ext(s_diaryEffectEndBG, effectImageIndex, x + (_middleWidth * _middleScaleX), y + _effectOffsetY, 1, 1, 0, c_white, 1);
    draw_sprite(s_diaryEffectParticles1, effectImageIndex, x, y + _effectOffsetY);
    draw_sprite(s_diaryEffectParticles2, effectImageIndex, x + (_textWidth / 2), y + _effectOffsetY);
    draw_sprite(s_diaryEffectParticles3, effectImageIndex, x + _textWidth, y + _effectOffsetY);
    
    if (effectImageIndex >= effectImageNumber)
    {
        effectFinished = true;
        effectImageIndex = effectImageNumber - 1;
    }
    else
    {
        effectImageIndex += effectImageSpeed;
    }
    
    effectDestroy = _floorEffectImageIndex > 5;
}

if (squareDraw)
{
    draw_sprite_ext(s_diarySquareIcon, 1, x + 1, y + 8, 1, 1, 0, _colorShadow, _alpha);
    draw_sprite_ext(s_diarySquareIcon, squareFrame, x, y + 7, 1, 1, 0, _color, _alpha);
}

draw_set_font(global.f_digits);
draw_set_alpha(_alpha);
draw_set_color(_colorShadow);
draw_text_transformed(x + _squareWidth + 1, y + 1, text, 0.5, 0.5, 0);
draw_set_color(_color);
draw_text_transformed(x + _squareWidth, y, text, 0.5, 0.5, 0);
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_font(_previousFont);
