function scr_drawSurfaceStone(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13)
{
    if (__is_undefined(arg10))
        arg10 = 0;
    
    if (__is_undefined(arg11))
        arg11 = 0;
    
    if (__is_undefined(arg12))
        arg12 = surface_get_width(arg0);
    
    if (__is_undefined(arg13))
        arg13 = surface_get_height(arg0);
    
    var _uNoiseTexture = shader_get_sampler_index(shd_stone, "uNoiseTexture");
    var _uStoneTexture = shader_get_sampler_index(shd_stone, "uStoneTexture");
    var _uSpriteUVS = shader_get_uniform(shd_stone, "uSpriteUVS");
    var _uNoiseUVS = shader_get_uniform(shd_stone, "uNoiseUVS");
    var _uStoneUVS = shader_get_uniform(shd_stone, "uStoneUVS");
    var _uNoiseTexelRatio = shader_get_uniform(shd_stone, "uNoiseTexelRatio");
    var _uStoneTexelRatio = shader_get_uniform(shd_stone, "uStoneTexelRatio");
    var _uThreshold = shader_get_uniform(shd_stone, "uThreshold");
    var _surfaceTexture = surface_get_texture(arg0);
    var _noiseTexture = sprite_get_texture(s_mainMenuSmokeNoise, 0);
    var _stoneTexture = sprite_get_texture(s_stoneTexture, 0);
    var _surfaceTexelWidth = texture_get_texel_width(_surfaceTexture) * arg1;
    var _surfaceTexelHeight = texture_get_texel_height(_surfaceTexture) * arg1;
    var _noiseTexelRatioWidth = texture_get_texel_width(_noiseTexture) / _surfaceTexelWidth;
    var _noiseTexelRatioHeight = texture_get_texel_height(_noiseTexture) / _surfaceTexelHeight;
    var _stoneTexelRatioWidth = texture_get_texel_width(_stoneTexture) / _surfaceTexelWidth;
    var _stoneTexelRatioHeight = texture_get_texel_height(_stoneTexture) / _surfaceTexelHeight;
    var _spriteUVS = texture_get_uvs(_surfaceTexture);
    var _noiseUVS = texture_get_uvs(_noiseTexture);
    var _stoneUVS = texture_get_uvs(_stoneTexture);
    shader_set(shd_stone);
    texture_set_stage(_uNoiseTexture, _noiseTexture);
    texture_set_stage(_uStoneTexture, _stoneTexture);
    shader_set_uniform_f(_uSpriteUVS, _spriteUVS[0], _spriteUVS[1], _spriteUVS[2] - _spriteUVS[0], _spriteUVS[3] - _spriteUVS[1]);
    shader_set_uniform_f(_uNoiseUVS, _noiseUVS[0], _noiseUVS[1], _noiseUVS[2] - _noiseUVS[0], _noiseUVS[3] - _noiseUVS[1]);
    shader_set_uniform_f(_uStoneUVS, _stoneUVS[0], _stoneUVS[1], _stoneUVS[2] - _stoneUVS[0], _stoneUVS[3] - _stoneUVS[1]);
    shader_set_uniform_f(_uNoiseTexelRatio, _noiseTexelRatioWidth, _noiseTexelRatioHeight);
    shader_set_uniform_f(_uStoneTexelRatio, _stoneTexelRatioWidth, _stoneTexelRatioHeight);
    shader_set_uniform_f(_uThreshold, arg9);
    scr_drawSurfaceClipped(arg0, arg2, arg3, arg10, arg11, arg12, arg13, arg4, arg5, arg7, arg8);
    shader_reset();
}
