function scr_drawSurfaceSolid(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10 = 0.99, arg11, arg12, arg13, arg14)
{
    if (__is_undefined(arg11))
        arg11 = 0;
    
    if (__is_undefined(arg12))
        arg12 = 0;
    
    if (__is_undefined(arg13))
        arg13 = surface_get_width(arg0);
    
    if (__is_undefined(arg14))
        arg14 = surface_get_height(arg0);
    
    var _uPercent = shader_get_uniform(shd_solid, "uPercent");
    var _uAlphaThreshold = shader_get_uniform(shd_solid, "uAlphaThreshold");
    var _uBorders = shader_get_uniform(shd_solid, "uBorders");
    var _uPremultAlpha = shader_get_uniform(shd_solid, "uPremultAlpha");
    var _bordersUVS = scr_surfaceBordersUVS(arg0, arg11, arg12, arg13, arg14);
    shader_set(shd_solid);
    shader_set_uniform_f(_uPercent, arg9);
    shader_set_uniform_f(_uAlphaThreshold, arg10);
    shader_set_uniform_f_array(_uBorders, _bordersUVS);
    shader_set_uniform_f(_uPremultAlpha, gpu_get_blendmode_normal() == 101);
    scr_drawSurfaceClipped(arg0, arg2, arg3, arg11, arg12, arg13, arg14, arg4, arg5, arg7, arg8);
    shader_reset();
}
