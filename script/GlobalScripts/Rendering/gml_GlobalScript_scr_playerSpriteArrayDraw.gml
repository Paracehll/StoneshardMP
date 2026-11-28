function scr_playerSpriteArrayDraw(arg0, arg1, arg2, arg3, arg4 = -1, arg5 = -4, arg6 = 0, arg7, arg8, arg9, arg10)
{
    arg1 = floor(arg1);
    arg6 = floor(arg6);
    arg4 = (arg4 == -1) ? 0 : arg4;
    arg5 = (arg5 == -4) ? 13386 : arg5;
    var _uBorders = shader_get_uniform(shd_player_part, "uBorders");
    var _uSpriteUVS = shader_get_uniform(shd_player_part, "uSpriteUVS");
    var _uClipTexture = shader_get_sampler_index(shd_player_part, "uClipTexture");
    var _uClipUVS = shader_get_uniform(shd_player_part, "uClipUVS");
    var _uMaskColorUse = shader_get_uniform(shd_player_part, "uMaskColorUse");
    var _bordersUVS = scr_spriteBordersUVS(arg0, arg1, arg7, arg8, arg9, arg10);
    var _spriteUVS = scr_spriteBordersUVS(arg0, arg1);
    var _clipTexture = sprite_get_texture(arg5, arg6);
    var _clipUVS = scr_spriteBordersUVS(arg5, arg6);
    shader_set(shd_player_part);
    shader_set_uniform_f_array(_uBorders, _bordersUVS);
    shader_set_uniform_f_array(_uSpriteUVS, _spriteUVS);
    texture_set_stage(_uClipTexture, _clipTexture);
    shader_set_uniform_f_array(_uClipUVS, _clipUVS);
    shader_set_uniform_f(_uMaskColorUse, arg4 != 0);
    draw_sprite_ext(arg0, arg1, arg2, arg3, 1, 1, 0, arg4, 1);
    shader_reset();
}
