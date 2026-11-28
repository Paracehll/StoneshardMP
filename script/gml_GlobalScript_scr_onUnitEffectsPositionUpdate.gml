function scr_onUnitEffectsPositionUpdate(arg0)
{
    with (arg0)
    {
        if (onUnitEffectsExistValidate)
        {
            onUnitEffectsExist = scr_onUnitEffectsExist(id);
            onUnitEffectsExistValidate = false;
        }
        
        if (isHidden || !onUnitEffectsExist)
            break;
        
        var _effectsList = scr_onUnitEffectsListGet(id, -4);
        var _effectsListSize = ds_list_size(_effectsList);
        var _spriteOriginX = stX;
        var _spriteOriginY = stY;
        var _spriteWiggleOffsetX = draw_x - stX;
        var _spriteWiggleOffsetY = draw_y - stY;
        var _spriteScaleX = sign(stScaleX);
        var _spriteScaleY = sign(stScaleY);
        var _spriteIndex = sprite_index;
        var _imageIndex = scr_normalizeImageIndex(sprite_index, floor(image_index));
        var _depth = depth;
        
        for (var _i = 0; _i < _effectsListSize; _i++)
        {
            var _effectsLayerList = ds_list_find_value(_effectsList, _i);
            var _effectsLayerListSize = ds_list_size(_effectsLayerList);
            
            for (var _j = 0; _j < _effectsLayerListSize; _j++)
            {
                with (ds_list_find_value(_effectsLayerList, _j))
                {
                    depth = _depth + depthOffsetSign;
                    originX = _spriteOriginX;
                    originY = _spriteOriginY;
                    offsetX = offsetBaseX;
                    offsetY = offsetBaseY;
                    scaleX = scaleBaseX;
                    scaleY = scaleBaseY;
                    
                    if (!noOrigins)
                    {
                        var _spriteOriginsArray = ds_map_find_value_ext(global.spritesCustomOriginsMap, _spriteIndex, -1);
                        
                        if (_spriteOriginsArray != -1)
                        {
                            var _imageIndexOriginArray = array_get_ext(_spriteOriginsArray, _imageIndex, -1);
                            
                            if (_imageIndexOriginArray != -1)
                            {
                                offsetX = _imageIndexOriginArray[0];
                                offsetY = _imageIndexOriginArray[1];
                            }
                        }
                    }
                    
                    if (noFlip)
                    {
                        x = originX + offsetX;
                        y = originY + offsetY;
                        image_xscale = scaleX;
                        image_yscale = scaleY;
                    }
                    else
                    {
                        x = originX + (offsetX * _spriteScaleX);
                        y = originY + (offsetY * _spriteScaleY);
                        image_xscale = scaleX * _spriteScaleX;
                        image_yscale = scaleY * _spriteScaleY;
                    }
                    
                    if (noWiggle)
                    {
                        x += _spriteWiggleOffsetX;
                        y += _spriteWiggleOffsetY;
                    }
                    
                    event_user(14);
                }
            }
        }
    }
}
