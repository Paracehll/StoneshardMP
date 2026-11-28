function scr_actionsLogStructures(arg0)
{
    if (arg0)
    {
        messagesList = __dsDebuggerListCreate();
        colorsMap = __dsDebuggerMapCreate();
        ds_map_add(colorsMap, "~pt~", make_color_rgb(190, 190, 190));
        ds_map_add(colorsMap, "~w~", 16777215);
        ds_map_add(colorsMap, "~c~", make_color_rgb(115, 192, 222));
        ds_map_add(colorsMap, "~p~", make_color_rgb(152, 114, 236));
        ds_map_add(colorsMap, "~dp~", make_color_rgb(80, 74, 234));
        ds_map_add(colorsMap, "~r~", make_color_rgb(236, 77, 73));
        ds_map_add(colorsMap, "~lr~", make_colour_rgb(197, 92, 92));
        ds_map_add(colorsMap, "~pr~", make_color_rgb(167, 125, 135));
        ds_map_add(colorsMap, "~ly~", make_color_rgb(255, 246, 181));
        ds_map_add(colorsMap, "~cy~", make_color_rgb(254, 228, 108));
        ds_map_add(colorsMap, "~y~", make_color_rgb(246, 187, 21));
        ds_map_add(colorsMap, "~o~", make_color_rgb(242, 141, 49));
        ds_map_add(colorsMap, "~lg~", make_color_rgb(103, 249, 116));
        ds_map_add(colorsMap, "~g~", make_color_rgb(94, 239, 37));
        ds_map_add(colorsMap, "~dg~", make_color_rgb(88, 175, 19));
        ds_map_add(colorsMap, "~sy~", make_color_rgb(213, 178, 146));
        ds_map_add(colorsMap, "~unc~", make_colour_rgb(89, 219, 76));
        ds_map_add(colorsMap, "~rare~", make_colour_rgb(76, 127, 255));
        ds_map_add(colorsMap, "~epic~", make_colour_rgb(255, 183, 43));
        ds_map_add(colorsMap, "~cursed~", make_colour_rgb(130, 72, 88));
        ds_map_add(colorsMap, "~unique~", make_colour_rgb(130, 72, 188));
        ds_map_add(colorsMap, "~treasure~", make_colour_rgb(229, 193, 85));
        ds_map_add(colorsMap, "~bottleR~", make_colour_rgb(158, 27, 49));
        ds_map_add(colorsMap, "~bottleG~", make_colour_rgb(14, 215, 142));
    }
    else
    {
        var _messagesListSize = ds_list_size(messagesList);
        
        for (var _i = 0; _i < _messagesListSize; _i++)
        {
            var _messageArray = ds_list_find_value(messagesList, _i);
            __dsDebuggerMapDestroy(_messageArray[0]);
            __dsDebuggerMapDestroy(_messageArray[1]);
        }
        
        messagesList = __dsDebuggerListDestroy(messagesList);
        colorsMap = __dsDebuggerMapDestroy(colorsMap);
    }
}
