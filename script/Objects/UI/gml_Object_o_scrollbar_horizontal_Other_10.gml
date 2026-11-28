var _scrollableWidthPrevious = scrollableWidth;
scrollableWidth = max(0, contentWidth - areaWidth);
positionEnd = (trackWidth - sprite_get_width(sprite_index)) + 2;
sensModifier = positionEnd / scrollableWidth;

if (scrollableWidth)
{
    var _hidden = guiBaseParent == global.guiBaseContainerHidden;
    
    if (reset)
    {
        scrolledWidth = resetReverse ? (scrollableWidth - resetOffset) : resetOffset;
        resetOffset = 0;
        reset = false;
    }
    
    position = clamp(positionEnd * (scrolledWidth / scrollableWidth), 0, positionEnd);
    spd = 0;
    guiVisibility = true;
    
    if (!_hidden)
    {
        scr_guiVisibleUpdate(id, true);
        scr_guiInteractiveEventUpdate(id, 15);
    }
    
    is_activate = true;
    image_yscale = 1;
    
    with (scrollbarLEFT)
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
    
    with (scrollbarRIGHT)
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
    resetOffset = 0;
    reset = false;
    spd = 0;
    guiVisibility = false;
    scr_guiVisibleUpdate(id, false);
    scr_guiInteractiveEventUpdate(id, -4);
    is_activate = false;
    image_yscale = 0;
    
    with (scrollbarLEFT)
    {
        guiVisibility = false;
        scr_guiVisibleUpdate(id, false);
        scr_guiInteractiveEventUpdate(id, -4);
        is_activate = false;
        image_yscale = 0;
    }
    
    with (scrollbarRIGHT)
    {
        guiVisibility = false;
        scr_guiVisibleUpdate(id, false);
        scr_guiInteractiveEventUpdate(id, -4);
        is_activate = false;
        image_yscale = 0;
    }
}

event_user(1);
