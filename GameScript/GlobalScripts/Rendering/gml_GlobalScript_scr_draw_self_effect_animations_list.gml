function scr_draw_self_effect_animations_list()
{
    var _animationsListSize = ds_list_size(animations_list);
    
    if (_animationsListSize)
    {
        var _x = stX;
        var _y = stY;
        var _scaleX = stScaleX;
        var _scaleY = stScaleY;
        var _waterDrawState = waterDrawState;
        
        for (var _i = 0; _i < _animationsListSize; _i++)
        {
            with (ds_list_find_value(animations_list, _i))
            {
                if (object_index == o_onUnitEffectWet || object_index == o_onUnitEffectStone)
                    continue;
                
                __show_debug_message(object_get_name(object_index) + " - " + sprite_get_name(sprite_index));
                
                if (!visibleAnim)
                    continue;
                
                switch (_waterDrawState)
                {
                    case 0:
                        if (other.isGround == 1)
                        {
                            x = _x + (offsetX * sign(_scaleX));
                            y = _y + (offsetY * sign(_scaleY));
                            image_xscale = _scaleX;
                            image_yscale = _scaleY;
                            draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
                        }
                        else
                        {
                            x = _x + (waterDeepOffsetX * sign(_scaleX));
                            y = _y + (waterDeepOffsetY * sign(_scaleY));
                            image_xscale = _scaleX;
                            image_yscale = _scaleY;
                            scr_drawSpritePart(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha, 0, 0, sprite_get_width(sprite_index), waterDeepDrawLimit);
                        }
                        
                        break;
                    
                    case 1:
                        x = _x + (offsetX * sign(_scaleX));
                        y = _y + (offsetY * sign(_scaleY));
                        image_xscale = _scaleX;
                        image_yscale = _scaleY;
                        scr_drawSpritePart(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha, 0, 0, sprite_get_width(sprite_index), sprite_get_yoffset(sprite_index) - offsetY);
                        break;
                    
                    case 2:
                        x = _x + (offsetX * sign(_scaleX));
                        y = _y + (offsetY * sign(_scaleY));
                        image_xscale = _scaleX;
                        image_yscale = _scaleY;
                        scr_drawSpritePart(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha, 0, sprite_get_yoffset(sprite_index) - offsetY, sprite_get_width(sprite_index), sprite_get_height(sprite_index));
                        break;
                }
            }
        }
    }
}
