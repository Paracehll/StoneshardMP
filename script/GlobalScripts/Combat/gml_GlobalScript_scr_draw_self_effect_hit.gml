function scr_draw_self_effect_hit()
{
    if (diss > 0)
    {
        var _diss = min(200, diss);
        var _alpha = (_diss * _diss) / 45000;
        
        if (_alpha > 0)
        {
            var _spriteWidth = sprite_get_width(sprite_index);
            var _spriteHeight = sprite_get_height(sprite_index);
            __gpu_set_blendmode(1);
            scr_drawSpriteSolid(sprite_index, image_index, stX, stY, stScaleX, stScaleY, image_angle, 255, _alpha, 1, 0.99, 0, 0, _spriteWidth, _spriteHeight);
            scr_drawSpriteSolid(sprite_index, image_index, stX, stY, stScaleX, stScaleY, image_angle, 16777215, _alpha, 1, 0.99, 0, 0, _spriteWidth, _spriteHeight);
            __gpu_set_blendmode(0);
        }
    }
}
