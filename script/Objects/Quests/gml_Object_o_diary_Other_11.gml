if (newest)
{
    if (infoText == -4)
    {
        infoText = scr_guiCreateSimple(id, 6674, depth, 0, -17);
        
        with (infoText)
            text = other.quest ? ds_list_find_value(global.journal_text, 13) : ds_list_find_value(global.journal_text, 14);
    }
    
    with (infoText)
        other.titleColor = make_color_rgb(lerp(color_get_red(make_colour_rgb(149, 121, 106)), color_get_red(textColor), image_alpha), lerp(color_get_green(make_colour_rgb(149, 121, 106)), color_get_green(textColor), image_alpha), lerp(color_get_blue(make_colour_rgb(149, 121, 106)), color_get_blue(textColor), image_alpha));
}

image_alpha = scr_approach(image_alpha, 1, 0.05);

if (image_alpha == 1 && !instance_exists(infoText))
{
    infoText = -4;
    
    with (targetsContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
            {
                guiVisibility = true;
                scr_guiVisibleUpdate(id, true);
            }
        }
    }
    
    stateEvent = 2;
}
