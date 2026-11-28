function scr_drawSurfaceThreshold(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13)
{
    if (__is_undefined(arg10))
        arg10 = 0;
    
    if (__is_undefined(arg11))
        arg11 = 0;
    
    if (__is_undefined(arg12))
        arg12 = surface_get_width(arg0);
    
    if (__is_undefined(arg13))
        arg13 = surface_get_height(arg0);
    
    var _uThreshold = shader_get_uniform(shd_threshold, "uThreshold");
    shader_set(shd_threshold);
    shader_set_uniform_f(_uThreshold, arg9);
    scr_drawSurfaceClipped(arg0, arg2, arg3, arg10, arg11, arg12, arg13, arg4, arg5, arg7, arg8);
    shader_reset();
}
