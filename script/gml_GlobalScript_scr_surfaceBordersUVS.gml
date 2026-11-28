function scr_surfaceBordersUVS(arg0, arg1, arg2, arg3, arg4)
{
    var _texture = surface_get_texture(arg0);
    var _texelWidth = texture_get_texel_width(_texture);
    var _texelHeight = texture_get_texel_height(_texture);
    
    if (__is_undefined(arg1))
        arg1 = 0;
    
    if (__is_undefined(arg2))
        arg2 = 0;
    
    if (__is_undefined(arg3))
        arg3 = surface_get_width(arg0);
    
    if (__is_undefined(arg4))
        arg4 = surface_get_height(arg0);
    
    return [arg1 * _texelWidth, arg2 * _texelHeight, arg3 * _texelWidth, arg4 * _texelHeight];
}
