function scr_actionsLogDrawFull()
{
    var _messagesListSize = ds_list_size(messagesList);
    
    if (!_messagesListSize)
        exit;
    
    var _heightTotal = actionsLog.heightTotalFull;
    var _heightScroll = max(0, _heightTotal - drawAreaHeight);
    var _scrollbarPositionPercent = 1 - buttonScrollbar.positionPercent;
    var _offsetScroll = _heightScroll * _scrollbarPositionPercent;
    var _offsetY = 0;
    
    if (updateDrawRange || scrollbarPositionPrevious != buttonScrollbar.position)
    {
        messagesDrawStart = -1;
        messagesDrawEnd = -1;
        var _i = _messagesListSize - 1;
        
        while (_i >= 0)
        {
            var _messageArray = ds_list_find_value(messagesList, _i);
            var _messageTextMap = _messageArray[1];
            var _messageHeight = ds_map_find_value(_messageTextMap, "height");
            _offsetY += _messageHeight;
            var _borderTop = -drawAreaHeight;
            var _borderBottom = 0;
            
            if ((-_offsetY + _offsetScroll) > _borderBottom)
            {
            }
            else
            {
                if (messagesDrawStart == -1)
                {
                    messagesDrawStart = _i;
                    messagesOffsetY = _offsetY - _messageHeight;
                }
                
                if ((-_offsetY + _messageHeight + _offsetScroll) < _borderTop)
                    messagesDrawEnd = _i + 1;
                
                if (messagesDrawStart != -1 && messagesDrawEnd != -1)
                    break;
            }
            
            _i--;
        }
        
        if (messagesDrawStart == -1)
            messagesDrawStart = _messagesListSize - 1;
        
        if (messagesDrawEnd == -1)
            messagesDrawEnd = 0;
        
        scrollbarPositionPrevious = buttonScrollbar.position;
        updateDrawRange = false;
    }
    
    _offsetY = messagesOffsetY;
    
    for (var _i = messagesDrawStart; _i >= messagesDrawEnd; _i--)
    {
        var _messageArray = ds_list_find_value(messagesList, _i);
        var _messageTextMap = _messageArray[1];
        var _messageHeight = ds_map_find_value(_messageTextMap, "height");
        var _messageRows = ds_map_find_value(_messageTextMap, "rows");
        _offsetY += _messageHeight;
        scr_colorTextDraw(_messageTextMap, drawPositionX, (drawPositionY - _offsetY) + _offsetScroll, 0, 0, 0, 1);
    }
}
