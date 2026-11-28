if (drawSprite)
{
    var _spriteIndex = is_deactivate ? spriteDeactivated : spriteDefault;
    
    if (_spriteIndex == -1)
        _spriteIndex = sprite_index;
    
    draw_sprite_ext(_spriteIndex, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

if (drawText)
{
    var _pressed = image_index == 1;
    var _color = is_deactivate ? make_colour_rgb(80, 80, 87) : textColor;
    var _alpha = max(0, image_alpha - (_pressed * 0.5));
    scr_drawText(x, y + _pressed, text, _color, 1, 1, global.f_digits, 0.5, _alpha);
}

if (!alarm[0])
    image_alpha = scr_approach(image_alpha, 1, 0.05);
