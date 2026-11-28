draw_sprite(checkboxSprite, selected, x, y);

if (enter)
    draw_sprite_ext(checkboxSprite, 2, x, y, 1, 1, 0, c_white, 0.15);

scr_drawText(x + checkboxSpriteWidth + textOffsetX, y + (checkboxSpriteHeight / 2), text, textColor, 0, 1);
