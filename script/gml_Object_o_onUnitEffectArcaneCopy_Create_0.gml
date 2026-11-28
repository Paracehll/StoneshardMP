event_inherited();
isBatchBreaker = true;
image_blend = make_color_rgb(143, 0, 179);
image_alpha = 0;
time = 0;
uTime = shader_get_uniform(shd_arcane_copy, "u_time");
uPulseIntensity = shader_get_uniform(shd_arcane_copy, "u_pulseIntensity");
uTexelSizeRatio = shader_get_uniform(shd_arcane_copy, "u_texelSizeRatio");
