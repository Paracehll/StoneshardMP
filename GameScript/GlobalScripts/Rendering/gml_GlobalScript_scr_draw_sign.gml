function scr_draw_sign()
{
    var _spriteID = argument[0];
    var _offsetX = -9;
    var _offsetY = -9;
    var _transform = 1.15 + (0.15 * sin(current_time / 100));
    
    if (argument_count >= 3)
    {
        _offsetX = argument[1];
        _offsetY = argument[2];
    }
    
    draw_sprite_ext(_spriteID, 0, x + _offsetX, y + _offsetY, _transform, _transform, 0, c_white, _transform);
}
