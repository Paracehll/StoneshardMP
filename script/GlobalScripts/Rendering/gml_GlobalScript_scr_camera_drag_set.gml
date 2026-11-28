function scr_camera_drag_set(arg0 = true, arg1 = true, arg2 = true)
{
    with (oCamera)
    {
        if (freeCamera != arg0)
            freeCamera = arg0;
        
        if (drag != arg1)
        {
            drag = arg1;
            dragOffsetX = 0;
            dragOffsetY = 0;
            
            if (drag)
                scr_guiControllerInteractiveObjectUpdate(object_index, object_index);
            else
                scr_guiControllerInteractiveObjectUpdate(2679, 2679);
        }
        
        if (edge != arg2)
        {
            edge = arg2;
            
            if (edge)
                scr_guiControllerInteractiveObjectUpdate(-1, -1);
            else
                scr_guiControllerInteractiveObjectUpdate(2679, 2679);
        }
    }
}
