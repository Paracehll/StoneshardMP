var _textColor = make_color_rgb(157, 121, 105);

if (active)
    _textColor = 16777215;
else if (disabled)
    _textColor = make_color_rgb(74, 72, 86);

if (hoverID != -4)
    draw_self();

scr_drawTextExt(x + nameOffsetX, y + nameOffsetY, name, _textColor, nameWidth);
