if (highlightSpriteIndex == -4)
    scr_drawSurfaceHighlight(surface, global.cameraScale, 0, 0, 1, 1, 0, image_blend, image_alpha, 0.3 * image_alpha, 0, 0, surfaceSize, surfaceSize);
else
    draw_sprite_ext(highlightSpriteIndex, highlightImageIndex, surfaceX, surfaceY, surfaceScaleX, surfaceScaleY, image_angle, image_blend, image_alpha);
