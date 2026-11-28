draw_self();

if (valueLeftDraw)
    scr_drawText(x - 8, y + (sprite_height / 2), valueLeft, 16777215, 2, 1);

if (valueRightDraw)
    scr_drawText(x + sprite_width + 8, y + (sprite_height / 2), valueRight, 16777215, 0, 1);
