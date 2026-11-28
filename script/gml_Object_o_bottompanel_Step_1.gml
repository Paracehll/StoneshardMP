if (global.UI_is_on && !scr_is_cutscene())
{
    if (guiBaseParent == global.guiBaseContainerHidden)
    {
        guiVisibility = true;
        scr_guiVisibleUpdate(id, true);
        scr_guiContainerChildAdd(global.guiBaseContainerSideBottom, id);
        scr_guiControllerInteractiveAdd(id);
    }
}
else if (guiBaseParent == global.guiBaseContainerSideBottom)
{
    guiVisibility = false;
    scr_guiVisibleUpdate(id, false);
    scr_guiContainerChildAdd(global.guiBaseContainerHidden, id);
    scr_guiControllerInteractiveRemove(id);
}
