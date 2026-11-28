scr_drawSpriteClipped(sprite_index, 0, x, y, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
scr_drawText(x + titleX, y + titleY, title, 16777215, 0, 0, global.f_digits);

if (permadeath == -4 || wipeVersion != global.slotsWipeVersion || compiler != global.slotsCompiler)
    draw_sprite(s_saveMenuSlotHeaderCorrupted, 0, x + iconsX, y + iconsY);
else if (permadeath)
    draw_sprite(s_saveMenuSlotHeaderSkull, 0, x + iconsX, y + iconsY);
