function scr_surfaceBlur(arg0, arg1 = 1, arg2 = 1)
{
    var _surfaceWidth = surface_get_width(arg0);
    var _surfaceHeight = surface_get_height(arg0);
    var _bufferSurfaceID = surface_create(_surfaceWidth, _surfaceHeight);
    var _uResolution = shader_get_uniform(shd_gaussianBlur, "uResolution");
    var _uScale = shader_get_uniform(shd_gaussianBlur, "uScale");
    var _uDirection = shader_get_uniform(shd_gaussianBlur, "uDirection");
    shader_set(shd_gaussianBlur);
    shader_set_uniform_f(_uResolution, _surfaceWidth);
    shader_set_uniform_f(_uScale, arg2);
    
    repeat (arg1)
    {
        shader_set_uniform_f(_uDirection, 1, 0);
        surface_set_target(_bufferSurfaceID);
        draw_clear_alpha(c_black, 0);
        draw_surface(arg0, 0, 0);
        __surface_reset_target();
        shader_set_uniform_f(_uDirection, 0, 1);
        surface_set_target(arg0);
        draw_clear_alpha(c_black, 0);
        draw_surface(_bufferSurfaceID, 0, 0);
        __surface_reset_target();
    }
    
    shader_reset();
    surface_free(_bufferSurfaceID);
}
