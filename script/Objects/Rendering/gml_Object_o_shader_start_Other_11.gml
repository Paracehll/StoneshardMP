gpu_set_blendmode_ext(bm_dest_color, bm_dest_alpha);
draw_sprite_ext(s_point, 0, global.cameraX, global.cameraY, global.cameraWidth, global.cameraHeight, 0, c_white, 0);
__gpu_set_blendmode(0);
event_user(3);
