if (global.gameBrightness == 1)
{
    if (surface_exists(surface))
    {
        surface_free(surface);
        surface = -4;
    }
    
    exit;
}

var _isSizeUpdate = false;
var _resolutionDataArray = scr_cameraResolutionGet();
var _gameWidth = _resolutionDataArray[0];
var _gameHeight = _resolutionDataArray[1];
var _gameScale = _resolutionDataArray[2];

if (_gameWidth != gameWidth || _gameHeight != gameHeight || _gameScale != gameScale)
    _isSizeUpdate = true;

gameWidth = _gameWidth;
gameHeight = _gameHeight;
gameScale = _gameScale;

if (!surface_exists(surface))
    surface = surface_create(gameWidth, gameHeight);
else if (_isSizeUpdate)
    surface_resize(surface, gameWidth, gameHeight);

gpu_set_blendmode_ext(bm_one, bm_zero);
surface_set_target(surface);
draw_clear_alpha(c_black, 0);
application_surface_copy();
__surface_reset_target();
shader_set(shd_brightness);
var _texture = surface_get_texture(surface);
var _value = global.gameBrightness;

if (_value > 1)
    _value = clamp(_value, 0, 1.2);

shader_set_uniform_f(uAmount, _value);
shader_set_uniform_f(uTexel, texture_get_texel_width(_texture), texture_get_texel_height(_texture));
draw_surface_ext(surface, global.cameraX, global.cameraY, 1 / gameScale, 1 / gameScale, 0, c_white, 1);
shader_reset();
__gpu_set_blendmode(0);
