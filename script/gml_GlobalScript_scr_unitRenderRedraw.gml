function scr_unitRenderRedraw(arg0, arg1, arg2, arg3)
{
    with (arg0)
    {
        var _onUnitEffectsBackgroundList = ds_list_find_value(onUnitEffectsList, 1);
        var _onUnitEffectsForegroundList = ds_list_find_value(onUnitEffectsList, 0);
        var _surface = arg2;
        var _surfaceNext = arg1;
        
        if (ds_list_size(_onUnitEffectsBackgroundList))
        {
            _surface = scr_onUnitEffectsDraw(_surface, _surfaceNext, _onUnitEffectsBackgroundList);
            _surfaceNext = (_surface == arg2) ? arg1 : arg2;
            surface_set_target(arg3);
            gpu_set_blendmode_normal(101);
            draw_surface_part_ext(_surface, 0, 0, surfaceSize, surfaceSize, surfaceOffsetX, surfaceOffsetY, 1, 1, color_premultalpha(image_blend, image_alpha), image_alpha);
            gpu_set_blendmode_normal(0);
            __surface_reset_target();
        }
        
        _surface = scr_onUnitEffectsDraw(_surface, _surfaceNext, _onUnitEffectsForegroundList, true);
        _surfaceNext = (_surface == arg2) ? arg1 : arg2;
        surface_set_target(arg3);
        gpu_set_blendmode_normal(101);
        draw_surface_part_ext(_surface, 0, 0, surfaceSize, surfaceSize, surfaceOffsetX, surfaceOffsetY, 1, 1, color_premultalpha(image_blend, image_alpha), image_alpha);
        gpu_set_blendmode_normal(0);
        __surface_reset_target();
    }
}
