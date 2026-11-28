function scr_dialog_create(arg0, arg1 = false)
{
    var _dialog = scr_guiCreateContainer(global.guiBaseContainerSideBottom, 9661);
    
    with (_dialog)
    {
        owner = arg0;
        speaker_instance = owner;
        sprite_index = arg1 ? s_monologue : s_dialogue;
        scr_adaptiveMenusInit();
        containerX = adaptiveOffsetX;
        containerY = adaptiveOffsetY;
        
        if (arg1)
        {
            containerWidth = 431;
            containerHeight = 81;
        }
        else
        {
            containerWidth = 417;
            containerHeight = 114;
        }
        
        is_monologue = arg1;
        scr_guiSizeUpdate(id, sprite_width, sprite_height);
        scr_adaptiveMenusPositionUpdate();
        mask = scr_guiCreateSimple(id, 9657, depth - 2);
        
        with (mask)
        {
            sprite_index = other.sprite_index;
            drawTitle = false;
        }
        
        scrollbarContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX + 419, adaptiveOffsetY + 13);
        scrollbarMask = scr_guiCreateSimple(id, 6836, depth, adaptiveOffsetX, adaptiveOffsetY);
        scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 3);
        scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 3, adaptiveOffsetX + 420, adaptiveOffsetY + 2);
        scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 3, adaptiveOffsetX + 420, adaptiveOffsetY + 103);
        
        with (scrollbarContainer)
        {
            sprite_index = s_point;
            image_xscale = 11;
            image_yscale = 88;
        }
        
        with (scrollbarMask)
        {
            image_xscale = 431;
            image_yscale = 114;
        }
        
        with (scrollbar)
        {
            trackHeight = 86;
            areaHeight = 114;
            scrollbarUP = other.scrollbarUP;
            scrollbarDOWN = other.scrollbarDOWN;
            mask = other.scrollbarMask;
        }
        
        with (scrollbarUP)
            scrollbar = other.scrollbar;
        
        with (scrollbarDOWN)
            scrollbar = other.scrollbar;
        
        container = scr_guiCreateContainer(id, 85, depth, containerX, containerY, 2, -4, scrollbar);
        scr_guiContainerVisibleAreaUpdate(container, containerWidth, containerHeight);
        render = scr_guiCreateContainer(container, 70, depth - 1);
        
        with (render)
        {
            dialogContainer = other.id;
            drawAreaWidth = other.containerWidth;
            drawAreaHeight = other.containerHeight;
            contentSpaceX = 2;
            contentSpaceY = 2;
        }
    }
    
    return _dialog;
}
