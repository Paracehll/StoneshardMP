if (!surface_exists(surf))
    surf = surface_create(gameWidth, gameHeight);

surface_set_target(surf);
draw_clear_alpha(c_black, 1);
__gpu_set_blendmode(3);

with (o_spotlight)
{
    if (visible && !object_is_ancestor(object_index, o_trap))
    {
        var alph = 1 + (0.1 * cos((current_time + seed) / 300));
        var _x = ((x + xshift) - global.cameraX) * other.gameScale;
        var _y = ((y + y_shift) - global.cameraY) * other.gameScale;
        var _imageScaleX = other.sutfnormalize * image_xscale * light_scale_x;
        var _imageScaleY = other.sutfnormalize * image_yscale * light_scale_y;
        var _alpha = alph * (lumalpha - other.dalph);
        draw_sprite_ext(lightSprite, lumFrame, _x, _y, _imageScaleX, _imageScaleY, 0, image_blend, _alpha);
    }
}

if (lightExists && nightTime)
{
    shader_set(shd_blackToAlphaConvertor);
    draw_surface_ext(lightSurface, -(cameraOffsetX + lightSurfaceOffset) * gameScale, -(cameraOffsetY + lightSurfaceOffset) * gameScale, gameScale, gameScale, 0, c_white, 0.01);
    shader_reset();
}

__gpu_set_blendmode(0);
__surface_reset_target();
