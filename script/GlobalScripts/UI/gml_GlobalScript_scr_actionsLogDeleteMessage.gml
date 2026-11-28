function scr_actionsLogDeleteMessage(arg0)
{
    with (o_actionsLog)
    {
        var _messageArray = ds_list_find_value(messagesList, arg0);
        var _messageTextMap = _messageArray[0];
        var _messageTextMapFull = _messageArray[1];
        heightTotal -= ds_map_find_value(_messageTextMap, "height");
        heightTotalFull -= ds_map_find_value(_messageTextMapFull, "height");
        __dsDebuggerMapDestroy(_messageArray[0]);
        __dsDebuggerMapDestroy(_messageArray[1]);
        ds_list_delete(messagesList, arg0);
    }
}
