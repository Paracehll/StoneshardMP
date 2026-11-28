var _scrollableHeightPrevious = scrollableHeight;
scrollableHeight = max(0, contentHeight - areaHeight);
positionEnd = (trackHeight - sprite_get_height(sprite_index)) + 2;
sensModifier = positionEnd / scrollableHeight;

if (scrollableHeight)
{
    var _hidden = guiBaseParent == global.guiBaseContainerHidden;
    
    if (reset)
    {
        scrolledHeight = resetReverse ? (scrollableHeight - resetOffset) : resetOffset;
        resetOffset = 0;
        reset = false;
    }
    
    position = clamp(positionEnd * (scrolledHeight / scrollableHeight), 0, positionEnd);
    spd = 0;
    guiVisibility = true;
    
    if (!_hidden)
    {
        scr_guiVisibleUpdate(id, true);
        scr_guiInteractiveEventUpdate(id, 15);
    }
    
    is_activate = true;
    image_yscale = 1;
    
    with (scrollbarUP)
    {
        guiVisibility = true;
        
        if (!_hidden)
        {
            scr_guiVisibleUpdate(id, true);
            scr_guiInteractiveEventUpdate(id, 15);
        }
        
        is_activate = true;
        image_yscale = 1;
    }
    
    with (scrollbarDOWN)
    {
        guiVisibility = true;
        
        if (!_hidden)
        {
            scr_guiVisibleUpdate(id, true);
            scr_guiInteractiveEventUpdate(id, 15);
        }
        
        is_activate = true;
        image_yscale = 1;
    }
}
else
{
    position = resetReverse ? positionEnd : 0;
    spd = 0;
    resetOffset = 0;
    reset = false;
    guiVisibility = false;
    scr_guiVisibleUpdate(id, false);
    scr_guiInteractiveEventUpdate(id, -4);
    is_activate = false;
    image_yscale = 0;
    
    with (scrollbarUP)
    {
        guiVisibility = false;
        scr_guiVisibleUpdate(id, false);
        scr_guiInteractiveEventUpdate(id, -4);
        is_activate = false;
        image_yscale = 0;
    }
    
    with (scrollbarDOWN)
    {
        guiVisibility = false;
        scr_guiVisibleUpdate(id, false);
        scr_guiInteractiveEventUpdate(id, -4);
        is_activate = false;
        image_yscale = 0;
    }
}

event_user(1);
