if (!surface_exists(noiseSurface))
{
    noiseSurface = surface_create(surfaceWidth, surfaceHeight);
    surface_set_target(noiseSurface);
    draw_clear_alpha(c_black, 0);
    __surface_reset_target();
}

if (!surface_exists(surface))
{
    surface = surface_create(surfaceWidth, surfaceHeight);
    surface_set_target(surface);
    draw_clear_alpha(c_black, 0);
    __surface_reset_target();
}

surface_set_target(noiseSurface);
draw_sprite_tiled(s_mainMenuSmokeNoise, 0, noiseX, noiseY);
__surface_reset_target();
surface_set_target(surface);
draw_clear_alpha(c_black, 0);
shader_set(shd_mainMenuSmoke);
draw_surface(noiseSurface, 0, 0);
shader_reset();
__surface_reset_target();
draw_surface_ext(surface, x, y - surfaceHeight, 1, 1, 0, c_white, 0.2);
draw_surface_ext(surface, x - 75, (y - surfaceHeight) + 25, 1, 1, 0, c_white, 0.2);
