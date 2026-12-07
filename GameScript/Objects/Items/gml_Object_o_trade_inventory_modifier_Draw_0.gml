draw_sprite(s_skillFrame, 0, x, y);
draw_sprite(modifierSpriteIndex, 0, x, y);

if (hoverID != -4)
    draw_sprite_ext(sprite_index, 0, x, y, 1, 1, 0, c_white, 0.065);
