event_inherited();

if (!surface_exists(surface))
    surface = surface_create(gameWidth, gameHeight);

if (!surface_exists(bufferSurface))
    bufferSurface = surface_create(gameWidth, gameHeight);

var _isChangeStep;

if (instance_exists(owner))
    _isChangeStep = owner.duration < recessionValue;
else
    _isChangeStep = false;

gpu_set_blendmode_ext(bm_one, bm_zero);
surface_set_target(surface);
draw_clear_alpha(c_black, 0);
application_surface_copy();
__surface_reset_target();
surface_set_target(bufferSurface);
draw_clear_alpha(c_black, 0);
shader_set(shd_badtrip_1);
shader_set_uniform_f(uni_time_shake, var_time_var);
shader_set_uniform_f(uni_blotsForce, var_blotsForce);
shader_set_uniform_f(uni_blotsSaturation, var_blotsSaturation);
shader_set_uniform_f(uni_blotsColor, var_blotsColor);
shader_set_uniform_f(uni_blotsOffset, var_blotsOffset);

if (_isChangeStep)
{
    var_blotsForce -= blotsForce_step;
    var_blotsSaturation -= blotsSaturation_step;
    var_blotsColor -= blotsColor_step;
    var_blotsOffset -= blotsblotsOffset_step;
}

draw_surface(surface, 0, 0);
shader_reset();
__surface_reset_target();
shader_set(shd_badtrip_2);
var _shiftMaskTexture = sprite_get_texture(s_glitchMask, 0);
gpu_set_tex_repeat_ext(uni_wave_shiftMask, true);
texture_set_stage(uni_wave_shiftMask, _shiftMaskTexture);
shader_set_uniform_f(uni_time, var_time_var);
shader_set_uniform_f(uni_shakeAmplitude, var_shakeAmplitude);
shader_set_uniform_f(uni_blotsColor_2, var_blotsColor_2);

if (_isChangeStep)
{
    var_shakeAmplitude -= shakeAmplitude_step;
    var_blotsColor_2 -= blotsColor_step_2;
}

draw_surface_ext(bufferSurface, global.cameraX, global.cameraY, 1 / gameScale, 1 / gameScale, 0, c_white, 1);
shader_reset();
__gpu_set_blendmode(0);

if (_isChangeStep)
    recessionValue--;

var_time_var += 0.04;
