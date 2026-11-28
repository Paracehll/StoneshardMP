function scr_drawSpriteOutline(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    arg1 = floor(arg1);
    var _uTexelSize = shader_get_uniform(shd_outline, "uTexelSize");
    var _spriteTexture = sprite_get_texture(arg0, arg1);
    shader_set(shd_outline);
    shader_set_uniform_f(_uTexelSize, texture_get_texel_width(_spriteTexture), texture_get_texel_height(_spriteTexture));
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    shader_reset();
}
