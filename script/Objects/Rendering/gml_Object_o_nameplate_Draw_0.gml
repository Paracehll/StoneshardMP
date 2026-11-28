var _bgColor = bgColorDefault;
var _bgAlpha = bgAlphaDefault;

if (hover)
{
    _bgColor = bgColorHover;
    _bgAlpha = bgAlphaHover;
}

draw_sprite_ext(s_point, 0, x, y, width, height, 0, _bgColor, _bgAlpha);
scr_drawText(x + spaceX, y + spaceY, text, textColor);
