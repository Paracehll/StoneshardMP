function scr_actionsLogDraw()
{
    var _messagesListSize = ds_list_size(messagesList);
    
    if (!_messagesListSize)
        exit;
    
    var _messagesDrawStart = min(_messagesListSize - 1, _messagesListSize - queue);
    var _messagesDrawEnd = max(0, _messagesDrawStart - maxDrawLength);
    var _messageArray = ds_list_find_value_ext(messagesList, _messagesDrawStart, -1);
    var _messagesOffsetY = 0;
    
    if (queue > 0)
    {
        var _speed = min(10, 5 + floor(queue / 5));
        queuePositionPercent = scr_approach(queuePositionPercent, 100, _speed);
        queuePositionPercentNormalized = queuePositionPercent / 100;
        _messageArray = ds_list_find_value_ext(messagesList, _messagesDrawStart, -1);
        var _messageMap = _messageArray[0];
        var _messageHeight = ds_map_find_value(_messageMap, "height");
        _messagesOffsetY += ((_messageHeight * easeOutCubic(queuePositionPercentNormalized)) - _messageHeight);
        
        if (queuePositionPercent >= 100)
        {
            queuePositionPercent = 0;
            queuePositionPercentNormalized = 1;
            queue = scr_approach(queue, 0, 1);
        }
    }
    
    if (global.actionsLogVisible && global.UI_is_on && instance_exists(o_player) && !scr_is_cutscene())
    {
        var _cameraX = global.cameraX + offsetX;
        var _cameraY = (global.cameraY + global.cameraHeight) - offsetY;
        
        for (var _i = _messagesDrawStart; _i >= _messagesDrawEnd; _i--)
        {
            _messageArray = ds_list_find_value(messagesList, _i);
            var _messageMap = _messageArray[0];
            var _messageHeight = ds_map_find_value(_messageMap, "height");
            var _alpha = alpha;
            _messagesOffsetY += _messageHeight;
            
            if (_i == _messagesDrawStart)
                _alpha = queuePositionPercentNormalized * alpha;
            
            if (_i == _messagesDrawEnd && (_messagesDrawStart - _messagesDrawEnd) == maxDrawLength)
                _alpha = (1 - queuePositionPercentNormalized) * alpha;
            
            if (_alpha > 0)
                scr_colorTextDraw(_messageMap, _cameraX + _messageArray[2], _cameraY - _messagesOffsetY, 0, 0, 0, _alpha);
        }
    }
}
