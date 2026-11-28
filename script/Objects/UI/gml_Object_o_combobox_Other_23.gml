active = false;

with (headerButton)
    arrowSpriteIndex = 6826;

scr_guiContainerChildrenDestroy(optionsContainer);

with (optionsContainer)
{
    guiVisibility = false;
    scr_guiVisibleUpdate(id, false);
    scr_guiContainerLayoutUpdate(id);
    image_xscale = guiWidth;
    image_yscale = guiHeight;
}
