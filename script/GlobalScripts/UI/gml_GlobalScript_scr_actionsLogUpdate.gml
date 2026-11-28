function scr_actionsLogUpdate(arg0)
{
    with (o_actionsLog)
    {
        var _messagesListSize = ds_list_size(messagesList);
        
        if (global.actionsLogCombine && global.actionsLogLast == arg0)
        {
            global.actionsLogLastNumber++;
            scr_actionsLogDeleteMessage(_messagesListSize - 1);
            scr_actionsLogAddMessage(arg0 + scr_actionsLogGetSpace() + "~w~[x" + string(global.actionsLogLastNumber) + "]~/~");
        }
        else
        {
            var _queue = 0;
            var _offset = 0;
            
            if (global.actionsLogTurnsLine)
            {
                if (global.actionsLogTurn == global.actionsLogTurnPrevious)
                    _offset = messageOffset;
                else
                    global.actionsLogTurnPrevious = global.actionsLogTurn;
            }
            
            scr_actionsLogAddMessage(arg0, _offset);
            _queue++;
            _messagesListSize++;
            var _messagesToDelete = max(0, _messagesListSize - maxLength);
            
            repeat (_messagesToDelete)
                scr_actionsLogDeleteMessage(0);
            
            global.actionsLogLast = arg0;
            global.actionsLogLastNumber = 1;
            
            if (global.actionsLogDelay)
                queue = min(maxLength, queue + _queue);
            else
                queue = 0;
        }
        
        alarm[0] = -1;
        maxAlpha = 1;
    }
}
