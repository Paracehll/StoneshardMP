image_xscale = 97;
image_yscale = scr_stringGetHeightExt(text, image_xscale - 4, global.f_digits, 0.5, textSep) + lineHeight;
scr_guiSizeUpdate(id, image_xscale, image_yscale);
