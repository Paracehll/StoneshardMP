active = true;

with (headerButton)
    arrowSpriteIndex = 6829;

var _optionsListSize = ds_list_size(optionsNamesList);
var _optionsDepth = optionsContainer.depth - 1;

for (var _i = 0; _i < _optionsListSize; _i++)
{
    with (scr_guiCreateInteractive(optionsContainer, 6829, _optionsDepth))
    {
        combobox = other.id;
        optionIndex = _i;
        selected = optionIndex == other.optionIndex;
        image_xscale = other.buttonWidth;
        image_yscale = other.buttonHeight;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
}

with (optionsContainer)
{
    guiVisibility = true;
    scr_guiVisibleUpdate(id, true);
    scr_guiContainerLayoutUpdate(id);
    image_xscale = guiWidth;
    image_yscale = guiHeight;
}
