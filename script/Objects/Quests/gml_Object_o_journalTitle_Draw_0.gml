if (icon != -4)
    draw_sprite(icon, 0, x + iconX, y + iconY);

scr_drawTextExt(x + textX, y + textY, text, 16777215, textWidth, 0, 0, global.f_digits, 0.5, textSep);
scr_hoversDrawLine(x, (y + guiHeight) - lineHeight, guiWidth, lineHeight);
