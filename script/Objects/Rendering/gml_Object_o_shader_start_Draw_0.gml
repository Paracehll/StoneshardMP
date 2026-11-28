event_user(5);
event_user(0);
surface_set_target(surf);
gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_src_color);
draw_surface(application_surface, -global.gameframe_offset_left * gameScale, -global.gameframe_offset_top * gameScale);
__gpu_set_blendmode(0);
__surface_reset_target();
shader_set(shd_saturation);
shader_set_uniform_f(uSaturationAmount, 1 + saturationRain + saturationFocus + saturationVignette);
var _dayNightColorRGB = scr_dayNightGetColorRGB(global.dayNightColorsArray);
var col = 0;
col = make_color_rgb(_dayNightColorRGB[0] / 2, _dayNightColorRGB[1] / 2, _dayNightColorRGB[2] / 2);

if (!instance_exists(o_biome_generation_controller))
    col = make_color_rgb(var_color[24] * 255, var_color[25] * 255, var_color[26] * 255);

draw_surface_ext(surf, global.cameraX, global.cameraY, 1 / gameScale, 1 / gameScale, 0, col, 1);

if (isPest && instance_exists(o_biome_generation_controller))
    draw_sprite_ext(s_point, 0, global.cameraX, global.cameraY, global.cameraWidth, global.cameraHeight, 0, c_green, 0.1);

shader_reset();
event_user(1);
