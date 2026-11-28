event_inherited();
camera_apply(global.cameraSurface);
var _uPercent = shader_get_uniform(shd_solid, "uPercent");
var _uAlphaThreshold = shader_get_uniform(shd_solid, "uAlphaThreshold");
var _uBorders = shader_get_uniform(shd_solid, "uBorders");
var _uPremultAlpha = shader_get_uniform(shd_solid, "uPremultAlpha");
shader_set(shd_solid);
shader_set_uniform_f(_uPercent, 1);
shader_set_uniform_f(_uAlphaThreshold, 0.99);
shader_set_uniform_f(_uBorders, 0, 0, 2048, 2048);
shader_set_uniform_f(_uPremultAlpha, false);

for (var _i = 0; _i < lootArrayLength; _i++)
{
    with (lootArray[_i])
    {
        if (draw_shadow)
            draw_sprite_ext(sprite_index, image_index, x + 1, y + 1, image_xscale, image_yscale, image_angle, make_color_rgb(34, 40, 48), 1);
    }
}

for (var _i = 0; _i < unitsArrayLength; _i++)
{
    with (unitsArray[_i])
    {
        if (isGround == 0)
            scr_draw_self_shadow(shadow_spr, draw_x, draw_y, 1, make_color_rgb(34, 40, 48), 1, false);
        else
            draw_sprite_ext(water_shadow, 0, draw_x, draw_y, sign(image_xscale), 1, 0, make_color_rgb(27, 30, 40), 1);
    }
}

shader_reset();
