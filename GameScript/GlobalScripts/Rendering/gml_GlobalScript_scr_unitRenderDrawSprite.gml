function scr_unitRenderDrawSprite(arg0)
{
    with (arg0)
    {
        if (!sprite_exists(sprite_index))
        {
            show_error_message("UNIT SPRITE ERROR", "Unit " + object_get_name(object_index) + " doesn't have sprite!");
            sprite_index = s_empty;
            image_index = 0;
            spr = sprite_index;
        }
        
        var _borderLeft = 0;
        var _borderTop = 0;
        var _borderRight = sprite_get_width(sprite_index);
        var _borderBottom = sprite_get_height(sprite_index);
        
        if (isGround == 0)
        {
            if (waterDrawState == 1)
            {
                _borderTop = 0;
                _borderBottom = sprite_get_yoffset(sprite_index);
            }
            else
            {
                _borderTop = sprite_get_yoffset(sprite_index);
                _borderBottom = _borderTop + (_borderBottom - _borderTop);
            }
        }
        
        var _color = (gpu_get_blendmode_normal() == 101) ? color_premultalpha(image_blend, image_alpha) : image_blend;
        
        if (isGround == 0)
            scr_drawSpritePart(sprite_index, image_index, stX, stY, stScaleX, stScaleY, image_angle, _color, image_alpha, _borderLeft, _borderTop, _borderRight, _borderBottom);
        else
            draw_sprite_ext(sprite_index, image_index, stX, stY, stScaleX, stScaleY, image_angle, _color, image_alpha);
    }
}
