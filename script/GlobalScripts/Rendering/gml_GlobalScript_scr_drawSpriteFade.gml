function scr_drawSpriteFade(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
{
    arg1 = floor(arg1);
    var _uAlphaMin = shader_get_uniform(shd_fade, "uAlphaMin");
    var _uBorders = shader_get_uniform(shd_fade, "uBorders");
    var _uPremultAlpha = shader_get_uniform(shd_fade, "uPremultAlpha");
    var _bordersUVS = scr_spriteBordersUVS(arg0, arg1, undefined, undefined, undefined, arg10);
    shader_set(shd_fade);
    shader_set_uniform_f(_uAlphaMin, arg9);
    shader_set_uniform_f_array(_uBorders, _bordersUVS);
    shader_set_uniform_f(_uPremultAlpha, gpu_get_blendmode_normal() == 101);
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    shader_reset();
}
