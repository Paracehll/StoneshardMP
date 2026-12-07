__gpu_set_blendmode(1);

with (c_lightingmaterial)
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha / 5);

if (lightExists && nightTime)
    draw_surface_ext(lightSurface, global.cameraX - cameraOffsetX - lightSurfaceOffset, global.cameraY - cameraOffsetY - lightSurfaceOffset, 1, 1, 0, c_white, (1 - dalph) / 3.3);

__gpu_set_blendmode(0);
