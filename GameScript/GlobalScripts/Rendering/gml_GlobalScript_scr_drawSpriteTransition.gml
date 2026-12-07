function scr_drawSpriteTransition(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9 = 1, arg10 = 0)
{
    arg1 = floor(arg1);
    var _uNoiseTexture = shader_get_sampler_index(shd_transition, "uNoiseTexture");
    var _uSpriteUVS = shader_get_uniform(shd_transition, "uSpriteUVS");
    var _uNoiseUVS = shader_get_uniform(shd_transition, "uNoiseUVS");
    var _uNoiseOffset = shader_get_uniform(shd_transition, "uNoiseOffset");
    var _uTexelRatio = shader_get_uniform(shd_transition, "uTexelRatio");
    var _uThreshold = shader_get_uniform(shd_transition, "uThreshold");
    var _spriteTexture = sprite_get_texture(arg0, arg1);
    var _noiseTexture = sprite_get_texture(s_mainMenuSmokeNoise, 0);
    var _spriteTexelWidth = texture_get_texel_width(_spriteTexture);
    var _spriteTexelHeight = texture_get_texel_height(_spriteTexture);
    var _noiseTexelWidth = texture_get_texel_width(_noiseTexture);
    var _noiseTexelHeight = texture_get_texel_height(_noiseTexture);
    var _texelRatioWidth = _noiseTexelWidth / _spriteTexelWidth;
    var _texelRatioHeight = _noiseTexelHeight / _spriteTexelHeight;
    var _spriteUVS = texture_get_uvs(_spriteTexture);
    var _noiseUVS = texture_get_uvs(_noiseTexture);
    var _noiseTexelOffsetX = floor(sprite_get_width(s_mainMenuSmokeNoise) * arg10) * _noiseTexelWidth;
    var _noiseTexelOffsetY = floor(sprite_get_height(s_mainMenuSmokeNoise) * arg10) * _noiseTexelHeight;
    shader_set(shd_transition);
    texture_set_stage(_uNoiseTexture, _noiseTexture);
    shader_set_uniform_f(_uSpriteUVS, _spriteUVS[0], _spriteUVS[1], _spriteUVS[2] - _spriteUVS[0], _spriteUVS[3] - _spriteUVS[1]);
    shader_set_uniform_f(_uNoiseUVS, _noiseUVS[0], _noiseUVS[1], _noiseUVS[2] - _noiseUVS[0], _noiseUVS[3] - _noiseUVS[1]);
    shader_set_uniform_f(_uNoiseOffset, _noiseTexelOffsetX, _noiseTexelOffsetY);
    shader_set_uniform_f(_uTexelRatio, _texelRatioWidth, _texelRatioHeight);
    shader_set_uniform_f(_uThreshold, arg9);
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    shader_reset();
}
