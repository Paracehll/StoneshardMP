surfaceOffsetX = 0;
surfaceOffsetY = 0;
surfaceWidth = min(4096, width);
surfaceHeight = min(4096, height);
image_xscale = width * drawScale;
image_yscale = height * drawScale;
scr_guiSizeUpdate(id, image_xscale, image_yscale);
