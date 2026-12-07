draw_self();
__gpu_set_blendmode(1);
draw_sprite_ext(s_light, 0, x + 16, y + 4, image_xscale, image_yscale, image_angle, blend, 0.8);
__gpu_set_blendmode(0);
