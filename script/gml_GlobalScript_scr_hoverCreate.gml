function scr_hoverCreate(arg0, arg1, arg2, arg3, arg4 = 0)
{
    var _hover = -4;
    
    if (object_is_ancestor(arg2, o_hoverRenderContent))
    {
        with (o_hoverRender)
        {
            if (parent == arg0 && owner == arg1)
                instance_destroy();
        }
        
        _hover = scr_guiCreateContainer(-4, 2349, -13000 + arg4);
        
        with (_hover)
        {
            parent = arg0;
            owner = arg1;
            placementsArray = arg3;
            contentRender = scr_guiCreateContainer(id, arg2, -13000 + arg4);
            
            with (contentRender)
            {
                guiVisibility = false;
                scr_guiVisibleUpdate(id, false);
                
                if (argument_count >= 6)
                    compingTo = arg0.contentRender;
                
                parent = _hover;
            }
            
            scr_guiPersistentUpdate(id, arg0.persistent);
            alarm[0] = 5;
        }
    }
    
    return _hover;
}
