if (enter)
    draw_self();

var _color = active ? activeColor : defaultColor;
draw_sprite_ext(s_point, 0, x + iconOffsetX + 1, y + iconOffsetY + 1, iconSize, iconSize, 0, c_black, 1);
draw_sprite_ext(s_point, 0, x + iconOffsetX, y + iconOffsetY, iconSize, iconSize, 0, _color, 1);
scr_drawTextExt(x + textOffsetX, y + textOffsetY, name, _color, textWidth);
