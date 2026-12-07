event_inherited();

with (guiParent)
{
    scr_guiContainerSpaceUpdate(rightContainer, 5, 5, 5, 5);
    scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 10);
    var _headerWidth = rightContainerWidth - 10;
    var _sectionContainer = scr_guiCreateContainer(rightContainer, 85, depth, 0, 0, 2);
    
    with (scr_guiCreateSimple(_sectionContainer, 1397, depth - 1))
    {
        text = ds_list_find_value(global.button_hover, 116);
        image_xscale = _headerWidth;
        image_yscale = 26;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
    
    var _buttonsContainer = scr_guiCreateContainer(_sectionContainer, 85, depth, 0, 0, 2);
    scr_guiContainerSpaceUpdate(_buttonsContainer, 5, 0, 0, 0);
    scr_guiContainerChildrenSpaceUpdate(_buttonsContainer, 0, 5);
    
    if (room == global.mainMenuRoom)
        scr_guiCreateCombobox(_buttonsContainer, 6823, depth - 1, 0, 0, ds_list_find_value(global.button_hover, 44));
    else
        scr_guiCreateText(_buttonsContainer, depth - 1, 0, 0, ds_list_find_value(global.other_hover, 62), make_colour_rgb(149, 121, 106));
    
    scr_guiCreateCheckbox(_buttonsContainer, 6807, depth - 1);
    _sectionContainer = scr_guiCreateContainer(rightContainer, 85, depth, 0, 0, 2);
    
    with (scr_guiCreateSimple(_sectionContainer, 1397, depth - 1))
    {
        text = ds_list_find_value(global.button_hover, 117);
        image_xscale = _headerWidth;
        image_yscale = 26;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
    
    _buttonsContainer = scr_guiCreateContainer(_sectionContainer, 85, depth, 0, 0, 2);
    scr_guiContainerSpaceUpdate(_buttonsContainer, 5, 0, 0, 0);
    scr_guiContainerChildrenSpaceUpdate(_buttonsContainer, 0, 5);
    scr_guiCreateCheckbox(_buttonsContainer, 6800, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 6810, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 6805, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 664, depth - 1);
    _sectionContainer = scr_guiCreateContainer(rightContainer, 85, depth, 0, 0, 2);
    
    with (scr_guiCreateSimple(_sectionContainer, 1397, depth - 1))
    {
        text = ds_list_find_value(global.button_hover, 118);
        image_xscale = _headerWidth;
        image_yscale = 26;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
    
    _buttonsContainer = scr_guiCreateContainer(_sectionContainer, 85, depth, 0, 0, 2);
    scr_guiContainerSpaceUpdate(_buttonsContainer, 5, 0, 0, 0);
    scr_guiContainerChildrenSpaceUpdate(_buttonsContainer, 0, 5);
    scr_guiCreateCheckbox(_buttonsContainer, 6801, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 6803, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 4249, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 6819, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 72, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 6816, depth - 1);
    scr_guiCreateCheckbox(_buttonsContainer, 6820, depth - 1);
    
    if (os_type == os_windows)
        scr_guiCreateCheckbox(_buttonsContainer, 2593, depth - 1);
    
    scr_guiCreateCheckbox(_buttonsContainer, 6811, depth - 1);
}
