if (scr_journalDiaryComplete())
{
    if (infoText == -4)
    {
        infoText = scr_guiCreateSimple(id, 6674, depth, 0, -17);
        
        with (infoText)
        {
            if (other.quest)
                text = (ds_map_find_value(other.map, "isComplete") == 1) ? ds_list_find_value(global.journal_text, 15) : ds_list_find_value(global.journal_text, 16);
            else
                text = (ds_map_find_value(other.map, "isComplete") == 2) ? ds_list_find_value(global.journal_text, 17) : ds_list_find_value(global.journal_text, 18);
        }
    }
    
    with (infoText)
        other.titleColor = make_color_rgb(lerp(color_get_red(make_colour_rgb(149, 121, 106)), color_get_red(textColor), image_alpha), lerp(color_get_green(make_colour_rgb(149, 121, 106)), color_get_green(textColor), image_alpha), lerp(color_get_blue(make_colour_rgb(149, 121, 106)), color_get_blue(textColor), image_alpha));
}

if (!instance_exists(infoText))
{
    image_alpha = scr_approach(image_alpha, 0, 0.05);
    
    with (targetsContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
            ds_list_find_value(guiChildrenList, _i).alphaMultiplier = other.image_alpha;
    }
    
    if (image_alpha == 0)
    {
        infoText = -4;
        
        if (alarm[0] == -1)
            alarm[0] = room_speed / 2;
        
        stateEvent = -4;
    }
}
