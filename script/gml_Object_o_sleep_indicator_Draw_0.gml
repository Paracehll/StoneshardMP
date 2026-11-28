image_xscale = lerp(image_xscale, 1, 0.07);
image_yscale = image_xscale;

if (image_xscale >= 0.9)
    image_alpha /= 1.4;

if (image_alpha <= 0.1)
    instance_destroy();

draw_sprite_ext(s_sleep_indicator, 0, x, y, image_xscale, image_yscale, 0, c_white, image_alpha);
