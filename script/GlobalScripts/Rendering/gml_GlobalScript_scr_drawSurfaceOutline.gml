function scr_drawSurfaceOutline(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12)
{
    if (__is_undefined(arg9))
        arg9 = 0;
    
    if (__is_undefined(arg10))
        arg10 = 0;
    
    if (__is_undefined(arg11))
        arg11 = surface_get_width(arg0);
    
    if (__is_undefined(arg12))
        arg12 = surface_get_height(arg0);
    
    var _uTexelSize = shader_get_uniform(shd_outline, "uTexelSize");
    var _surfaceTexture = surface_get_texture(arg0);
    shader_set(shd_outline);
    shader_set_uniform_f(_uTexelSize, texture_get_texel_width(_surfaceTexture) * arg1, texture_get_texel_height(_surfaceTexture) * arg1);
    scr_drawSurfaceClipped(arg0, arg2, arg3, arg9, arg10, arg11, arg12, arg4, arg5, arg7, arg8);
    shader_reset();
}
