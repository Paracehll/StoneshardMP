var _blendmodeNormalPrevious = gpu_get_blendmode_normal();
draw_clear_alpha(c_black, 0);
gpu_set_blendmode_normal(101);
scr_drawSurfaceFade(surface, 0, 0, 1, 1, 0, 16777215, 1, 1 - image_alpha, surfaceSize * 0.75, 0, 0, surfaceSize, surfaceSize);
gpu_set_blendmode_normal(_blendmodeNormalPrevious);
