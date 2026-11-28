if (visible && (speakerTextLength != speakerTextLengthMax || speakerTextAlpha != speakerTextAlphaMax))
{
    if (alarm[0] == -1 && mouse_check_button_pressed(mb_left))
    {
        speakerTextLength = speakerTextLengthMax;
        speakerTextAlpha = speakerTextAlphaMax;
    }
    else
    {
        speakerTextLength = scr_approach(speakerTextLength, speakerTextLengthMax, 1.5);
        speakerTextAlpha = scr_approach(speakerTextAlpha, speakerTextAlphaMax, 0.2);
    }
    
    var _buttonsActivity = speakerTextLength == speakerTextLengthMax;
    
    with (buttonsContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
                is_activate = _buttonsActivity;
        }
    }
    
    surfaceRedraw = true;
}
