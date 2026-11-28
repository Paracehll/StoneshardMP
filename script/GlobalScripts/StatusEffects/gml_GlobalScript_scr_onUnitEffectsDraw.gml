function scr_onUnitEffectsDraw(arg0, arg1, arg2, arg3 = false)
{
    var _surface = arg0;
    var _surfaceNext = arg1;
    var _effectsListSize = ds_list_size(arg2);
    var _cameraScale = global.cameraScale;
    var _cameraScaleNormalized = global.cameraScaleNormalized;
    var _surfaceSize = surfaceSize;
    var _surfaceOriginX = surfaceOriginX * _cameraScale;
    var _surfaceOriginY = surfaceOriginY * _cameraScale;
    var _surfaceWiggleOffsetX = (draw_x - stX) * _cameraScale;
    var _surfaceWiggleOffsetY = (draw_y - stY) * _cameraScale;
    var _spriteScaleX = sign(stScaleX);
    var _spriteScaleY = sign(stScaleY);
    var _spriteIndex = sprite_index;
    var _imageIndex = scr_normalizeImageIndex(sprite_index, floor(image_index));
    var _spriteAngle = image_angle;
    surface_set_target(_surface);
    gpu_set_blendmode_normal(100);
    draw_clear_alpha(c_black, 0);
    
    if (arg3)
    {
        if (sprite_exists(_spriteIndex))
        {
            draw_sprite_ext(_spriteIndex, _imageIndex, _surfaceOriginX, _surfaceOriginY, _cameraScale, _cameraScale, 0, c_white, 1);
        }
        else
        {
            show_error_message("UNIT SPRITE ERROR", "Unit " + object_get_name(object_index) + " doesn't have sprite!");
            _spriteIndex = 9502;
            _imageIndex = 0;
            sprite_index = _spriteIndex;
            image_index = _imageIndex;
            spr = sprite_index;
        }
    }
    
    for (var _i = 0; _i < _effectsListSize; _i++)
    {
        with (ds_list_find_value(arg2, _i))
        {
            if (isBatchBreaker)
            {
                gpu_set_blendmode_ext(bm_one, bm_zero);
                __surface_reset_target();
                surface_set_target(_surfaceNext);
                draw_clear_alpha(c_black, 0);
                draw_surface_part_ext(_surface, 0, 0, _surfaceSize, _surfaceSize, 0, 0, 1, 1, 16777215, 1);
                __surface_reset_target();
                _surface = _surfaceNext;
                _surfaceNext = (_surface == arg0) ? arg1 : arg0;
                surface_set_target(_surface);
                __gpu_set_blendmode(0);
            }
            
            surface = _surfaceNext;
            surfaceSize = _surfaceSize;
            surfaceOriginX = _surfaceOriginX;
            surfaceOriginY = _surfaceOriginY;
            surfaceOffsetX = offsetBaseX * _cameraScale;
            surfaceOffsetY = offsetBaseY * _cameraScale;
            surfaceScaleX = scaleBaseX * _cameraScale;
            surfaceScaleY = scaleBaseY * _cameraScale;
            
            if (!noOrigins)
            {
                var _spriteOriginsArray = ds_map_find_value_ext(global.spritesCustomOriginsMap, _spriteIndex, -1);
                
                if (_spriteOriginsArray != -1)
                {
                    var _imageIndexOriginArray = array_get_ext(_spriteOriginsArray, _imageIndex, -1);
                    
                    if (_imageIndexOriginArray != -1)
                    {
                        surfaceOffsetX = _imageIndexOriginArray[0] * _cameraScale;
                        surfaceOffsetY = _imageIndexOriginArray[1] * _cameraScale;
                    }
                }
            }
            
            if (noFlip)
            {
                surfaceX = surfaceOriginX + (surfaceOffsetX * _spriteScaleX);
                surfaceY = surfaceOriginY + (surfaceOffsetX * _spriteScaleY);
                surfaceScaleX *= _spriteScaleX;
                surfaceScaleY *= _spriteScaleY;
            }
            else
            {
                surfaceX = _surfaceOriginX + (offsetX * _cameraScale);
                surfaceY = _surfaceOriginY + (offsetY * _cameraScale);
            }
            
            if (noWiggle)
            {
                surfaceX += (_surfaceWiggleOffsetX * _spriteScaleX);
                surfaceY += (_surfaceWiggleOffsetY * _spriteScaleY);
            }
            
            if (noRotation)
            {
            }
            
            event_user(13);
            event_user(10);
        }
    }
    
    gpu_set_blendmode_normal(0);
    __surface_reset_target();
    return _surface;
}
