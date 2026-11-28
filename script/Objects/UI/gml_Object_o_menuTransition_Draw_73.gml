if (sprite == -4)
{
    var _surface = surface_create(global.cameraWidth, global.cameraHeight);
    surface_set_target(_surface);
    draw_clear_alpha(c_white, 1);
    __surface_reset_target();
    sprite = sprite_create_from_surface(_surface, 0, 0, global.cameraWidth, global.cameraHeight, false, false, 0, 0);
    surface_free(_surface);
}

scr_drawSpriteTransition(sprite, 0, global.cameraX, global.cameraY, image_xscale, image_yscale, image_angle, image_blend, image_alpha, threshold, noiseOffset);
