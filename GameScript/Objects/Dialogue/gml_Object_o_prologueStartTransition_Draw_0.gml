event_user(0);
surface_set_target(surface);
__gpu_set_blendmode(3);
gpu_set_colorwriteenable(false, false, false, true);
draw_sprite_ext(s_light, 0, global.cameraWidth / 2, global.cameraHeight / 2, scale, scale, 0, image_blend, 0.1);
gpu_set_colorwriteenable(true, true, true, true);
__gpu_set_blendmode(0);
__surface_reset_target();
draw_surface_ext(surface, x, y, 1, 1, 0, surfaceColor, 1);
scale += 0.05;
var _sizePercent = 1 - min(1, scale / 3);
var _r = ceil(surfaceColorArray[0] * _sizePercent);
var _g = ceil(surfaceColorArray[1] * _sizePercent);
var _b = ceil(surfaceColorArray[2] * _sizePercent);
surfaceColor = make_color_rgb(_r, _g, _b);

if (scale > 20)
    instance_destroy();
