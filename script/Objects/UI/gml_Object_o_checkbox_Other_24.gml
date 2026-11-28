textWidth = scr_stringGetWidth(text, global.f_dmg);
image_xscale = checkboxSpriteWidth + textOffsetX + textWidth;
image_yscale = checkboxSpriteHeight;
scr_guiSizeUpdate(id, image_xscale, image_yscale);
