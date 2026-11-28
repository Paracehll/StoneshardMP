draw_self();
__gpu_set_blendmode(1);
var _scale = 7 * (1 + (0.1 * sin(current_time / 300)) + (random(10) / 1000));
draw_sprite_ext(s_light, 0, x + (sprite_width / 2), y + (sprite_height / 2), _scale, _scale, image_angle, c_white, 0.13);
__gpu_set_blendmode(0);
