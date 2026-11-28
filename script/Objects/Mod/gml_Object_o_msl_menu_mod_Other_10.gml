event_inherited();

with (guiParent)
{
    scr_guiContainerSpaceUpdate(rightContainer, 5, 5, 5, 5);
    scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 10);
    var _headerWidth = rightContainerWidth - 10;
    _sectionContainer = scr_guiCreateContainer(rightContainer, 85, depth, 0, 0, 2);
    
    with (scr_guiCreateSimple(_sectionContainer, 1397, depth - 1))
    {
        text = "Bestiary";
        image_xscale = _headerWidth;
        image_yscale = 26;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
    
    _buttonsContainer = scr_guiCreateContainer(_sectionContainer, 85, depth, 0, 0, 2);
    scr_guiContainerSpaceUpdate(_buttonsContainer, 5, 0, 0, 0);
    scr_guiContainerChildrenSpaceUpdate(_buttonsContainer, 0, 5);
    scr_guiCreateCombobox(_buttonsContainer, 9670, depth - 1, 0, 0, "Hotkey");
    _sectionContainer = scr_guiCreateContainer(rightContainer, 85, depth, 0, 0, 2);
    
    with (scr_guiCreateSimple(_sectionContainer, 1397, depth - 1))
    {
        text = "Trader Lookup";
        image_xscale = _headerWidth;
        image_yscale = 26;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
    
    _buttonsContainer = scr_guiCreateContainer(_sectionContainer, 85, depth, 0, 0, 2);
    scr_guiContainerSpaceUpdate(_buttonsContainer, 5, 0, 0, 0);
    scr_guiContainerChildrenSpaceUpdate(_buttonsContainer, 0, 5);
    scr_guiCreateCombobox(_buttonsContainer, 9671, depth - 1, 0, 0, "Hotkey");
    scr_guiCreateCheckbox(_buttonsContainer, 9672, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 9673, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 9674, depth - 1);
}
