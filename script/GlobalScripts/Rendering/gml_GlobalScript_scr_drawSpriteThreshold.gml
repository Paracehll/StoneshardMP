function scr_drawSpriteThreshold(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
{
    var _uThreshold = shader_get_uniform(shd_threshold, "uThreshold");
    shader_set(shd_threshold);
    shader_set_uniform_f(_uThreshold, arg9);
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    shader_reset();
}
