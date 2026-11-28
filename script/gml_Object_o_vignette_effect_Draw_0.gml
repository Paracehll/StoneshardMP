if (!surface_exists(surface))
{
    surface = surface_create(gameWidth / gameScale, gameHeight / gameScale);
    surface_set_target(surface);
    draw_clear_alpha(c_white, 1);
    __surface_reset_target();
}

shader_set(shd_vignette);
shader_set_uniform_f(uRadius, radius + (0.1 * ((cos(current_time / 250) + 1) / 2)));
draw_surface_ext(surface, global.cameraX, global.cameraY, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
shader_reset();
