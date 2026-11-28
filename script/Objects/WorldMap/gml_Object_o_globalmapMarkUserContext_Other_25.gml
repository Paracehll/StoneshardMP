switch (guiInteractiveState)
{
    case 0:
        enter = true;
        break;
    
    case 1:
        enter = false;
        break;
    
    case 2:
        with (o_globalmap)
        {
            var _meetingList = __dsDebuggerListCreate();
            var _meetingListSize = 0;
            var _gridX = global.glmapUserMarkX div 52;
            var _gridY = global.glmapUserMarkY div 52;
            var _offsetX = global.glmapUserMarkX - (_gridX * 52);
            var _offsetY = global.glmapUserMarkY - (_gridY * 52);
            var _mark = scr_globalmapMarkCreate(1402, other.markSpriteIndex, other.markImageIndex, _gridX, _gridY, _offsetX, _offsetY);
            scr_guiContainerRebuild(marksContainer);
            scr_guiContainerUpdate(marksContainer);
            
            with (_mark)
            {
                depth = other.depth - 10;
                _meetingListSize = instance_place_list(x, y, 1402, _meetingList, false);
            }
            
            for (var _i = 0; _i < _meetingListSize; _i++)
            {
                var _meetingMark = ds_list_find_value(_meetingList, _i);
                
                if (_mark != _meetingMark)
                    instance_destroy(_meetingMark);
            }
            
            _meetingList = __dsDebuggerListDestroy(_meetingList);
        }
        
        with (guiParent)
            event_user(15);
        
        audio_play_sound(snd_checkbox_on, 4, 0);
        break;
}
