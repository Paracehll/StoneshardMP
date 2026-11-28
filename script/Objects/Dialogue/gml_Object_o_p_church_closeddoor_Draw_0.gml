image_index = 0;

if (place_meeting(x, y, o_unit))
    image_alpha = lerp(image_alpha, 0, 0.3);
else
    image_alpha = lerp(image_alpha, 1, 0.3);

draw_sprite(sprite_index, 1, x, y);
draw_self();
