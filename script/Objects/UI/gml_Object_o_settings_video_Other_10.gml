event_inherited();

with (guiParent)
{
    scr_guiContainerSpaceUpdate(rightContainer, 10, 10, 10, 10);
    scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 5);
    
    if (room == global.mainMenuRoom)
        scr_guiCreateCombobox(rightContainer, 6826, depth - 1, 0, 0, ds_list_find_value(global.button_hover, 42));
    else
        scr_guiCreateText(rightContainer, depth - 1, 0, 0, ds_list_find_value(global.other_hover, 47), make_colour_rgb(149, 121, 106));
    
    scr_guiCreateCombobox(rightContainer, 1347, depth - 1, 0, 0, ds_list_find_value(global.button_hover, 125));
    scr_guiCreateCombobox(rightContainer, 5364, depth - 1, 0, 0, ds_list_find_value(global.button_hover, 120));
    scr_guiCreateCombobox(rightContainer, 6827, depth - 1, 0, 0, ds_list_find_value(global.button_hover, 63));
    var _container = scr_guiCreateContainer(rightContainer, 85, depth);
    scr_guiSizeUpdate(_container, rightContainerWidth, 14);
    scr_guiCreateText(_container, depth - 1, 0, 2, ds_list_find_value(global.button_hover, 140), make_colour_rgb(149, 121, 106));
    
    with (scr_guiCreateContainer(_container, 6778, depth - 1, 75, 2))
    {
        slider = scr_guiCreateInteractive(id, 910, depth - 1);
        
        with (slider)
        {
            valueMin = 0.5;
            valueMax = 1.5;
            positionPercent = scr_convertToNewRange(global.gameBrightness, 0, 1, valueMin, valueMax);
            event_user(1);
        }
    }
    
    scr_guiCreateCheckbox(rightContainer, 6806, depth - 1, 0, 0);
    
    if (os_type == os_windows)
        scr_guiCreateCheckbox(rightContainer, 6815, depth - 1, 0, 0);
}
