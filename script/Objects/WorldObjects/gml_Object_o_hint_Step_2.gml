if (is_method(destroyMethod) && destroyMethod())
    instance_destroy();

if (scr_is_cutscene())
{
    if (guiBaseParent == global.guiBaseContainerVisible)
    {
        scr_guiVisibleUpdate(id, false);
        scr_guiContainerChildAdd(global.guiBaseContainerHidden, id);
        scr_guiVisibleUpdate(arrow, false);
        
        with (checkbox)
            is_activate = false;
        
        with (buttonClose)
            is_activate = false;
        
        with (buttonContinue)
            is_activate = false;
    }
}
else if (guiBaseParent == global.guiBaseContainerHidden)
{
    scr_guiVisibleUpdate(id, true);
    scr_guiContainerChildAdd(global.guiBaseContainerVisible, id);
    scr_guiVisibleUpdate(arrow, true);
    
    with (checkbox)
        is_activate = true;
    
    with (buttonClose)
        is_activate = true;
    
    with (buttonContinue)
        is_activate = true;
}
