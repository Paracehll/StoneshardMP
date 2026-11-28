draw_clear_alpha(c_black, 0);
shader_set(shd_arcane_copy);
shader_set_uniform_f(uTime, time);
shader_set_uniform_f(uPulseIntensity, 0.3);
shader_set_uniform_f(uTexelSizeRatio, 4, 4);
scr_drawSurfaceClipped(surface, 0, 0, 0, 0, surfaceSize, surfaceSize, 1, 1, color_premultalpha(image_blend, image_alpha), image_alpha);
shader_reset();
time += 0.05;
