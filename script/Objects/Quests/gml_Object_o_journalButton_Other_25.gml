if (!disabled)
{
    scr_guiInteractiveEventUpdate(id, 1);
    scr_guiInteractiveStateUpdate(id, 0, 1, 4);
}

guiHeight = scr_stringGetHeightExt(text, guiWidth - 4) + 2;
image_xscale = guiWidth;
image_yscale = guiHeight;
scr_guiSizeUpdate(id, image_xscale, image_yscale);
