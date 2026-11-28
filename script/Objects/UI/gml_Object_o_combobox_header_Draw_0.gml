if (pressed)
    arrowImageIndex = 1;
else if (enter)
    arrowImageIndex = 2;
else
    arrowImageIndex = 0;

draw_sprite(arrowSpriteIndex, arrowImageIndex, (x + image_xscale) - 10, y + 1);
