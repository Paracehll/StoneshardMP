if (keyboard_check_pressed(vk_space))
{
}

scr_lightListUpdate(lightMaterialList);
lightExists = scr_lightExistsList(lightMaterialList);
nightTime = !(instance_exists(o_biome_generation_controller) && ds_map_find_value(global.timeDataMap, "hours") >= 10 && ds_map_find_value(global.timeDataMap, "hours") <= 18);

if (lightExists && nightTime)
{
    lightSurface = surface_create_validate(lightSurface, lightSurfaceWidth, lightSurfaceHeight, false, true);
    lightBufferSurface1 = surface_create_validate(lightBufferSurface1, lightSurfaceWidth, lightSurfaceHeight, false, true);
    lightBufferSurface2 = surface_create_validate(lightBufferSurface2, lightSurfaceWidth, lightSurfaceHeight, false, true);
    
    if (lightUpdateCounter >= (lightUpdateStep * (2 - global.effectsQuality)))
    {
        var _surfaceX = global.cameraX - lightSurfaceOffset;
        var _surfaceY = global.cameraY - lightSurfaceOffset;
        __dsDebuggerListClear(lightDepthOrderList);
        __dsDebuggerListClear(lightDepthOrderAlphaList);
        scr_lightOccludersCollect(lightObjectsList, lightMaterialList, lightDepthOrderList, lightDepthOrderAlphaList);
        scr_lightOccludersListSort(lightDepthOrderList);
        scr_lightOccludersListSort(lightDepthOrderAlphaList);
        shader_set(shd_light_solid);
        surface_set_target(lightBufferSurface1);
        draw_clear_alpha(c_black, 0);
        var _depthOrderListSize = ds_list_size(lightDepthOrderList);
        
        for (var _i = 0; _i < _depthOrderListSize; _i++)
        {
            with (ds_list_find_value(lightDepthOrderList, _i))
                draw_sprite_ext(sprite_index, image_index, floor(x - _surfaceX), floor(y - _surfaceY), image_xscale, image_yscale, image_angle, scr_lightGetColorDepth(), image_alpha);
        }
        
        __surface_reset_target();
        surface_set_target(lightBufferSurface2);
        draw_clear_alpha(c_black, 0);
        var _depthOrderAlphaListSize = ds_list_size(lightDepthOrderAlphaList);
        
        for (var _i = 0; _i < _depthOrderAlphaListSize; _i++)
        {
            with (ds_list_find_value(lightDepthOrderAlphaList, _i))
                draw_sprite_ext(sprite_index, image_index, floor(x - _surfaceX), floor(y - _surfaceY), image_xscale, image_yscale, image_angle, scr_lightGetColorDepth(), image_alpha);
        }
        
        __surface_reset_target();
        shader_reset();
        
        if (newPipeline)
            gpu_set_blendmode_normal(100);
        
        shader_set(shd_light);
        surface_set_target(lightSurface);
        draw_clear_alpha(c_black, newPipeline ? 1 : 0);
        texture_set_stage(uLightDepthTexture, surface_get_texture(lightBufferSurface1));
        texture_set_stage(uLightDepthAlphaTexture, surface_get_texture(lightBufferSurface2));
        shader_set_uniform_f(uLightDepthTextureSize, lightSurfaceWidth, lightSurfaceHeight);
        var _lightMaterialListSize = ds_list_size(lightMaterialList);
        var _uLightDepth = uLightDepth;
        
        for (var _i = 0; _i < _lightMaterialListSize; _i++)
        {
            with (ds_list_find_value(lightMaterialList, _i))
            {
                if (visible)
                {
                    shader_set_uniform_f(_uLightDepth, scr_lightGetColorDepth(1));
                    var _x = floor(x - _surfaceX);
                    var _y = floor(y - _surfaceY);
                    var _alpha = ((image_alpha * 0.85) + (sin((current_time / 600) + random(0.4)) / 6)) * alpha_multiplier_lt;
                    var _color = other.newPipeline ? color_premultalpha(image_blend, image_alpha) : image_blend;
                    
                    if (multiplier_lt == 0)
                    {
                        draw_sprite_ext(sprite_index_lt, image_index, _x, _y, image_xscale, image_yscale, image_angle, _color, _alpha);
                    }
                    else
                    {
                        for (var _offset = 1; _offset <= multiplier_lt; _offset++)
                        {
                            draw_sprite_ext(sprite_index_lt, image_index, _x, _y, image_xscale, image_yscale, image_angle, _color, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x + _offset, _y, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x - _offset, _y, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x, _y + _offset, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x, _y - _offset, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x + _offset, _y + _offset, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x - _offset, _y + _offset, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x + _offset, _y - _offset, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                            draw_sprite_ext(sprite_index_lt, image_index, _x - _offset, _y - _offset, image_xscale, image_yscale, image_angle, image_blend, _alpha);
                        }
                    }
                    
                    if (event_lt != -1)
                        event_user(event_lt);
                }
            }
        }
        
        shader_reset();
        __surface_reset_target();
        
        if (newPipeline)
        {
            gpu_set_blendmode_normal(0);
            scr_surfaceBlurNew(lightSurface, lightBufferSurface1, lightBufferSurface2, 2, 10, 10, 1.5);
        }
        else
        {
            scr_surfaceBlur(lightSurface, lightBlurStep + (lightBlurStep * global.effectsQuality), 1.8);
        }
        
        previousCameraX = global.cameraX;
        previousCameraY = global.cameraY;
        cameraOffsetX = 0;
        cameraOffsetY = 0;
        lightUpdateCounter = 0;
    }
    else
    {
        cameraOffsetX = global.cameraX - previousCameraX;
        cameraOffsetY = global.cameraY - previousCameraY;
        lightUpdateCounter++;
    }
}
