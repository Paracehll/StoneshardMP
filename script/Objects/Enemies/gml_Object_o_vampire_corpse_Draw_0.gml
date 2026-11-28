blooddiss /= 1.1;

if (blood_ext)
    draw_sprite_ext(s_bloodpuddle, 0, x, y + 4, 1 - blooddiss, 1 - blooddiss, 0, image_blend, 1 - blooddiss);

if (instance_exists(light))
{
    light.alpha /= 1.1;
    light.lumalpha = light.alpha;
}

xx = lerp(xx, x, 0.5);
yy = lerp(yy, y, 0.5);

if (global.GFX)
{
    shader_set(sh_whiteblend);
    shader_set_uniform_f(white_col, diss);
}

draw_sprite_ext(sprite_index, image_index, xx, yy, image_xscale, image_yscale - ((diss * 0.09) / 60), image_angle, image_blend, image_alpha);
shader_reset();
diss /= 1.2;
