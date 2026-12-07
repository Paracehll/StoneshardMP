if (text != "N/A")
    scr_guiLayoutOffsetUpdate(id, guiLayoutOffsetLeft + textOffsetX, guiLayoutOffsetTop);

headerButton = scr_guiCreateInteractive(id, 6821, depth - 1, 2, 2);

with (headerButton)
{
    combobox = other.id;
    image_xscale = other.buttonWidth;
    image_yscale = other.buttonHeight;
    scr_guiSizeUpdate(id, image_xscale, image_yscale);
}

optionsContainer = scr_guiCreateContainer(id, 5103, depth - 1, 0, image_yscale - 2, 2);
scr_guiContainerSpaceUpdate(optionsContainer, 2, 0, 2, 3);
