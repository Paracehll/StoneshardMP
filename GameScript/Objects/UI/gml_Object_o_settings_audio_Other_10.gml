event_inherited();

with (guiParent)
{
    scr_guiContainerSpaceUpdate(rightContainer, 10, 10, 10, 10);
    scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 15);
    var _slidesArray = [[ds_list_find_value(global.button_hover, 24), 6780, global.gain], [ds_list_find_value(global.button_hover, 25), 6783, global.gain_music], [ds_list_find_value(global.button_hover, 27), 6781, global.gain_dialog], [ds_list_find_value(global.button_hover, 26), 6784, global.gain_sfx], [ds_list_find_value(global.button_hover, 28), 6786, global.gain_ambience]];
    var _slidesArrayLength = array_length(_slidesArray);
    
    for (var _i = 0; _i < _slidesArrayLength; _i++)
    {
        var _container = scr_guiCreateContainer(rightContainer, 85, depth);
        scr_guiSizeUpdate(_container, rightContainerWidth, 14);
        scr_guiCreateText(_container, depth - 1, 0, 2, _slidesArray[_i][0], make_colour_rgb(149, 121, 106));
        
        with (scr_guiCreateContainer(_container, 6778, depth - 1, 118, 2))
        {
            slider = scr_guiCreateInteractive(id, _slidesArray[_i][1], depth - 1);
            
            with (slider)
            {
                valueMin = 0;
                valueMax = 1;
                positionPercent = _slidesArray[_i][2];
                event_user(1);
            }
        }
    }
    
    scr_guiCreateCheckbox(rightContainer, 3747, depth - 1, 0, 0);
}
