if (drag != dragNext)
{
    if (dragNext)
    {
        with (guiParent)
        {
            drag = true;
            mapOffsetSpeed = 1;
            mapOffsetNextX = mapOffsetX;
            mapOffsetNextY = mapOffsetY;
            mapTargetGridX = -4;
            mapTargetGridY = -4;
        }
        
        markID = -4;
        event_user(1);
        highlightGridX = -1;
        highlightGridY = -1;
        event_user(2);
        scr_guiControllerInteractiveObjectUpdate(object_index, object_index);
    }
    else
    {
        with (guiParent)
            drag = false;
        
        scr_guiControllerInteractiveObjectUpdate(2679, 2679);
    }
    
    drag = dragNext;
}
