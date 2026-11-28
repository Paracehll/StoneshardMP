if (shadowIndex != -1)
    draw_sprite(sprite_index, floor(shadowIndex), x, y);

if (image_alpha < 1)
    scr_drawSpriteFade(sprite_index, floor(imageIndex), x, y, 1, 1, 0, 16777215, 1, alphaMin, sprite_height * alphaPercent);

if (image_alpha != 0)
    draw_sprite_ext(sprite_index, floor(imageIndex), x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

image_alpha = scr_approach(image_alpha, !unitMeeting, 0.2);
