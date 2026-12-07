function scr_drawSpritePart(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12)
{
    arg1 = floor(arg1);
    var _uBorders = shader_get_uniform(shd_part, "uBorders");
    var _bordersUVS = scr_spriteBordersUVS(arg0, arg1, arg9, arg10, arg11, arg12);
    shader_set(shd_part);
    shader_set_uniform_f_array(_uBorders, _bordersUVS);
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    shader_reset();
}
