function scr_actionsLogAddMessage(arg0, arg1 = 0)
{
    with (o_actionsLog)
    {
        var _messageTextMap = __dsDebuggerMapCreate();
        var _messageTextMapFull = __dsDebuggerMapCreate();
        var _array = array_create(3);
        scr_colorTextCreate(_messageTextMap, arg0, make_color_rgb(190, 190, 190), maxWidth - arg1, 0.5, global.f_dmg, colorsMap);
        scr_colorTextCreate(_messageTextMapFull, arg0, make_color_rgb(190, 190, 190), (maxWidthFull - arg1) * 2, 1, global.f_dmg, colorsMap);
        _array[0] = _messageTextMap;
        _array[1] = _messageTextMapFull;
        _array[2] = arg1;
        heightTotal += ds_map_find_value(_messageTextMap, "height");
        heightTotalFull += ds_map_find_value(_messageTextMapFull, "height");
        ds_list_add(messagesList, _array);
    }
}
