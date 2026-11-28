if (!place_meeting(x, y, o_unit))
    image_alpha = lerp(image_alpha, 1, 0.2);
else
    image_alpha = lerp(image_alpha, 0, 0.2);
