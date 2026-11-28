var _cameraScale = global.cameraScale;
scr_drawSurfaceStone(surface, _cameraScale, 0, 0, 1, 1, image_angle, image_blend, image_alpha, threshold, 0, 0, surfaceSize, surfaceSize);
scr_drawSurfaceThreshold(surface, _cameraScale, 0, 0, 1, 1, 0, 0, 0.25, threshold * 0.2, 0, 0, surfaceSize, surfaceSize);
scr_drawSurfaceInline(surface, _cameraScale, 0, 0, 1, 1, 0, make_color_rgb(36, 42, 42), threshold, 0, 0, surfaceSize, surfaceSize);
