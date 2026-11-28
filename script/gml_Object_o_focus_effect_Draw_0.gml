if (!surface_exists(surface))
    surface = surface_create(gameWidth, gameHeight);

gpu_set_blendmode_ext(bm_one, bm_zero);
surface_set_target(surface);
draw_clear_alpha(c_black, 0);
application_surface_copy();
__surface_reset_target();
shader_set(shd_focus);
shader_set_uniform_f(uDistortion, distortion * image_alpha);
shader_set_uniform_f(uStrength, strength * image_alpha);
shader_set_uniform_f(uSeparation, separation * image_alpha);
shader_set_uniform_f(uIterations, iterations + (iterations * global.effectsQuality));
draw_surface_ext(surface, global.cameraX, global.cameraY, 1 / gameScale, 1 / gameScale, 0, c_white, 1);
shader_reset();
__gpu_set_blendmode(0);
