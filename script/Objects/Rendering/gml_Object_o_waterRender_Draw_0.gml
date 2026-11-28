if (!surface_exists(surface))
    surface = surface_create(gameWidth, gameHeight);

gpu_set_blendmode_normal(100);
surface_set_target(surface);
draw_clear_alpha(c_black, 0);
event_user(0);
__surface_reset_target();
shader_set(shd_underwater);
shader_set_uniform_f(uTime, time);
shader_set_uniform_f(uTexelSize, texelWidth, texelHeight);
shader_set_uniform_f(uAmplitude, amplitudeX, amplitudeY);
shader_set_uniform_f(uCameraPosition, (global.cameraX / frequencyX) * doublePI, (global.cameraY / frequencyY) * doublePI);
shader_set_uniform_f(uCameraSize, (global.cameraWidth / frequencyX) * doublePI, (global.cameraHeight / frequencyY) * doublePI);
draw_surface_ext(surface, global.cameraX, global.cameraY, 1 / gameScale, 1 / gameScale, 0, waterColor, waterMix);
shader_reset();
gpu_set_blendmode_normal(0);
