function scr_surfaceBlurNew(arg0, arg1, arg2, arg3 = 1, arg4 = 1, arg5 = 1, arg6 = 1)
{
    var _surfaceTexture = surface_get_texture(arg0);
    var _texelWidth = texture_get_texel_width(_surfaceTexture);
    var _texelHeight = texture_get_texel_height(_surfaceTexture);
    var _uIterations = shader_get_uniform(shd_gaussianBlurNew, "uIterations");
    var _uSigma = shader_get_uniform(shd_gaussianBlurNew, "uSigma");
    var _uTexelSize = shader_get_uniform(shd_gaussianBlurNew, "uTexelSize");
    var _uDirection = shader_get_uniform(shd_gaussianBlurNew, "uDirection");
    var _uMultiplier = shader_get_uniform(shd_gaussianBlurNew, "uMultiplier");
    gpu_set_blendmode_ext(bm_one, bm_zero);
    surface_set_target(arg1);
    draw_clear_alpha(c_black, 0);
    draw_surface(arg0, 0, 0);
    __surface_reset_target();
    shader_set(shd_gaussianBlurNew);
    shader_set_uniform_f(_uIterations, arg4);
    shader_set_uniform_f(_uSigma, arg5);
    shader_set_uniform_f(_uTexelSize, _texelWidth, _texelHeight);
    shader_set_uniform_f(_uMultiplier, arg6);
    
    repeat (arg3)
    {
        shader_set_uniform_f(_uDirection, 1, 0);
        surface_set_target(arg2);
        draw_clear_alpha(c_black, 0);
        draw_surface(arg1, 0, 0);
        __surface_reset_target();
        shader_set_uniform_f(_uDirection, 0, 1);
        surface_set_target(arg1);
        draw_clear_alpha(c_black, 0);
        draw_surface(arg2, 0, 0);
        __surface_reset_target();
    }
    
    shader_reset();
    surface_set_target(arg0);
    draw_clear_alpha(c_black, 0);
    shader_set(shd_unpremultiplyAlpha);
    draw_surface(arg1, 0, 0);
    shader_reset();
    __surface_reset_target();
    __gpu_set_blendmode(0);
}
