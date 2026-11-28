repeat (guiChildrenCount)
{
    var _child = ds_list_find_value(guiChildrenList, 0);
    
    with (_child)
    {
        guiVisibility = false;
        scr_guiVisibleUpdate(id, false);
        x = -15000;
        y = -15000;
    }
    
    scr_guiContainerChildRemove(id, _child);
    scr_guiPersistentUpdate(_child, true);
    scr_guiInteractiveEventUpdate(_child, -4);
}

var _visible = guiBaseParent != global.guiBaseContainerHidden;
var _buffWidth = buffWidth;
var _buffHeight = buffHeight;
var _buffOffsetLeft = buffOffsetLeft;
var _buffOffsetTop = buffOffsetTop;

for (var _i = 0; _i < buffsArrayLength; _i++)
{
    var _buff = buffsArray[_i];
    
    with (_buff)
    {
        guiVisibility = true;
        scr_guiVisibleUpdate(id, _visible);
        scr_guiSizeUpdate(id, _buffWidth, _buffHeight);
        scr_guiLayoutOffsetUpdate(id, _buffOffsetLeft, _buffOffsetTop);
    }
    
    scr_guiContainerChildAdd(id, _buff);
    scr_guiInteractiveEventUpdate(_buff, 14);
}

event_user(1);
