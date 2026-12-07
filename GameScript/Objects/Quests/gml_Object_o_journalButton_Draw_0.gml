if (enter)
    draw_self();

var _textColor = disabledColor;

if (!disabled)
    _textColor = active ? activeColor : defaultColor;

scr_drawTextExt(x + 2, y + 1, text, _textColor, guiWidth - 4);
