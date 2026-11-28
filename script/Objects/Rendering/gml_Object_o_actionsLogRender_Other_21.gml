event_inherited();
var _messagesList = actionsLog.messagesList;
var _messagesListSize = ds_list_size(_messagesList);
var _offsetY = 0;

for (var _i = 0; _i < _messagesListSize; _i++)
{
    var _messageArray = ds_list_find_value(_messagesList, _i);
    var _messageTextMap = _messageArray[1];
    var _messageWidth = ds_map_find_value(_messageTextMap, "width");
    var _messageHeight = ds_map_find_value(_messageTextMap, "height");
    var _x = contentX + _messageArray[2];
    var _y = contentY + _offsetY;
    
    if (scr_isInBounds(_x, _y, _messageWidth, _messageHeight, 0, 0, surfaceWidth, surfaceHeight))
        scr_colorTextDraw(_messageTextMap, _x, _y);
    
    _offsetY += _messageHeight;
}
