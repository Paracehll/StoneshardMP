if (!instance_exists(o_shockwave_distortion_wave))
    exit;

var _resolutionDataArray = scr_cameraResolutionGet();
var _gameWidth = _resolutionDataArray[0];
var _gameHeight = _resolutionDataArray[1];
var _gameScale = _resolutionDataArray[2];
var _isSizeUpdate = false;

if (_gameWidth != gameWidth || _gameHeight != gameHeight || _gameScale != gameScale)
    _isSizeUpdate = true;

gameWidth = _gameWidth;
gameHeight = _gameHeight;
gameScale = _gameScale;

if (!surface_exists(mainSurface))
    mainSurface = surface_create(gameWidth, gameHeight);
else if (_isSizeUpdate)
    surface_resize(mainSurface, gameWidth, gameHeight);

var _rw = floor(gameWidth * resolutionScale);
var _rh = floor(gameHeight * resolutionScale);

if (!surface_exists(distortionSurface))
    distortionSurface = surface_create(gameWidth, gameHeight);
else if (_isSizeUpdate || !(surface_get_width(distortionSurface) == _rw && surface_get_height(distortionSurface) == _rh))
    surface_resize(distortionSurface, _rw, _rh);

surface_set_target(distortionSurface);
draw_clear(make_color_rgb(127, 127, 255));
gpu_set_blendmode_ext(bm_dest_color, bm_src_color);
shader_set(shd_normalmap_blend);
var _scale = resolutionScale * _gameScale;
var _uBlendIn = shader_get_uniform(shd_normalmap_blend, "uBlendIn");

with (o_shockwave_distortion_wave)
{
    var _x = (x - global.cameraX) * _scale;
    var _y = (y - global.cameraY) * _scale;
    var _xs = image_xscale * _scale;
    var _ys = image_yscale * _scale;
    shader_set_uniform_f(_uBlendIn, image_alpha);
    draw_sprite_ext(sprite_index, image_index, _x, _y, _xs, _ys, image_angle, c_white, 1);
}

shader_reset();
__gpu_set_blendmode(0);
__surface_reset_target();
gpu_set_blendmode_ext(bm_one, bm_zero);
surface_set_target(mainSurface);
draw_clear_alpha(c_black, 0);
application_surface_copy();
__surface_reset_target();
shader_set(shaderRef);
gpu_set_tex_filter_ext(uDistortionNormalMap, true);
texture_set_stage(uDistortionNormalMap, surface_get_texture(distortionSurface));
draw_surface_ext(mainSurface, global.cameraX, global.cameraY, 1 / gameScale, 1 / gameScale, 0, c_white, 1);
gpu_set_tex_filter_ext(uDistortionNormalMap, false);
shader_reset();
__gpu_set_blendmode(0);
