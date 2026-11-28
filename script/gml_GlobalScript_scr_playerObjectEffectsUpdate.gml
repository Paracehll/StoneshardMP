function scr_playerObjectEffectsUpdate(arg0, arg1, arg2, arg3 = 0, arg4 = 0)
{
    with (arg0)
    {
        var _effectsArrayLength = array_length(effects_objects_ids_array);
        
        for (var _i = 0; _i < _effectsArrayLength; _i++)
            scr_onUnitEffectDestroy(effects_objects_ids_array[_i], false);
        
        effects_objects_ids_array = [];
        
        switch (arg1)
        {
            case 9807:
            case 14990:
            case 16265:
                if (arg2 == 0)
                {
                    array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 823, -58, 12 + arg3, -13 + arg4));
                    array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 513, -1, 12 + arg3, -13 + arg4));
                    
                    for (var _i = 0; _i < 2; _i++)
                    {
                        with (effects_objects_ids_array[_i])
                            scaleBaseX = -1;
                    }
                }
                else
                {
                    array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 823, -58, -11 + arg3, -11 + arg4));
                    array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 513, -1, -11 + arg3, -11 + arg4));
                }
                
                with (effects_objects_ids_array[1])
                {
                    ownerIsGroundMax = 0;
                    light.light_radius = 9;
                }
                
                break;
            
            case 3187:
            case 7728:
            case 11058:
                var _isFire = false;
                
                with (children)
                    _isFire = object_is(object_index, 5060) && ds_map_find_value(data, "is_fire") == true;
                
                if (_isFire)
                {
                    if (arg2 == 0)
                    {
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, 9 + arg3, -19 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, 12 + arg3, -20 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, 15 + arg3, -18 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, 9 + arg3, -19 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, 12 + arg3, -20 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, 15 + arg3, -18 + arg4));
                        
                        for (var _i = 0; _i < 6; _i++)
                        {
                            with (effects_objects_ids_array[_i])
                                scaleBaseX = -1;
                        }
                    }
                    else
                    {
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, -9 + arg3, -17 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, -13 + arg3, -17 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, -15 + arg3, -14 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, -9 + arg3, -17 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, -13 + arg3, -17 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, -15 + arg3, -14 + arg4));
                    }
                    
                    for (var _i = 3; _i < 6; _i++)
                    {
                        with (effects_objects_ids_array[_i])
                        {
                            ownerIsGroundMax = 0;
                            
                            if (_i == 3)
                            {
                                light.light_radius = 8;
                                light.alpha /= 2;
                            }
                            else
                            {
                                light.is_light_to_remove_from_array = false;
                                light.alpha /= 2;
                            }
                        }
                    }
                }
                
                break;
            
            case 6797:
            case 2501:
            case 3184:
                var _isFire = false;
                
                with (children)
                    _isFire = object_is(object_index, 5252) && ds_map_find_value(data, "is_fire") == true;
                
                if (_isFire)
                {
                    if (arg2 == 0)
                    {
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, 10 + arg3, -15 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, 10 + arg3, -15 + arg4));
                        
                        for (var _i = 0; _i < 2; _i++)
                        {
                            with (effects_objects_ids_array[_i])
                                scaleBaseX = -1;
                        }
                    }
                    else
                    {
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 6162, -58, -14 + arg3, -12 + arg4));
                        array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2855, -1, -14 + arg3, -12 + arg4));
                    }
                    
                    with (effects_objects_ids_array[1])
                    {
                        ownerIsGroundMax = 0;
                        light.light_radius = 7;
                    }
                }
                
                break;
            
            case 14532:
            case 4221:
            case 13719:
                var _isFire = false;
                var _effectSpriteIndex = 9502;
                var _lightBlendColor = -1;
                
                with (children)
                {
                    if (object_is(object_index, 2043))
                    {
                        _isFire = ds_map_find_value(data, "is_fire") == true;
                        _effectSpriteIndex = char_sprite_fire;
                        _lightBlendColor = light_blend_color;
                    }
                }
                
                if (arg2 == 0)
                    array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2749, -58, 8 + arg3, -10 + arg4));
                else
                    array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2749, -58, -8 + arg3, -9 + arg4));
                
                with (effects_objects_ids_array[0])
                {
                    scr_onUnitEffectSpritesUpdate(id, _effectSpriteIndex, _effectSpriteIndex, _effectSpriteIndex);
                    
                    if (_isFire)
                    {
                        image_index = 0;
                        
                        if (_lightBlendColor != -1)
                        {
                            light.sprite_index = s_light_indicator;
                            light.lumFrame = 2;
                            light.blend = _lightBlendColor;
                            light.image_blend = _lightBlendColor;
                        }
                        
                        ownerIsGroundMax = 0;
                        light.light_radius = 9;
                    }
                    else
                    {
                        image_index = 1;
                        instance_destroy(light);
                        light = -4;
                    }
                }
                
                break;
            
            case 16410:
                var _isFire = false;
                var _effectSpriteIndex = 9502;
                var _lightBlendColor = -1;
                
                with (children)
                {
                    if (object_is(object_index, 2043))
                    {
                        _isFire = ds_map_find_value(data, "is_fire") == true;
                        _effectSpriteIndex = char_sprite_fire_belt;
                        _lightBlendColor = light_blend_color;
                    }
                }
                
                array_push(effects_objects_ids_array, scr_onUnitEffectCreate(5376, 2749, -57, 3 + arg3, -6 + arg4));
                
                with (effects_objects_ids_array[0])
                {
                    scr_onUnitEffectSpritesUpdate(id, _effectSpriteIndex, _effectSpriteIndex, _effectSpriteIndex);
                    
                    if (_isFire)
                    {
                        image_index = 0;
                        
                        if (_lightBlendColor != -1)
                        {
                            light.sprite_index = s_light_indicator;
                            light.lumFrame = 2;
                            light.blend = _lightBlendColor;
                            light.image_blend = _lightBlendColor;
                        }
                        
                        ownerIsGroundMax = 0;
                        light.light_radius = 9;
                    }
                    else
                    {
                        image_index = 1;
                        instance_destroy(light);
                        light = -4;
                    }
                    
                    useMask = true;
                }
                
                break;
        }
    }
}
