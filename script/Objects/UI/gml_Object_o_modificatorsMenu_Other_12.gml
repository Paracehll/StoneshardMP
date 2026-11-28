if (active && guiChildrenCount && global.UI_is_on && instance_exists(o_player) && !scr_is_cutscene())
{
    if (guiBaseParent == global.guiBaseContainerHidden)
    {
        scr_guiVisibleUpdate(id, true);
        scr_guiContainerChildAdd(global.guiBaseContainerSideTop, id);
        scr_guiControllerInteractiveAdd(id);
    }
}
else if (guiBaseParent == global.guiBaseContainerSideTop)
{
    scr_guiVisibleUpdate(id, false);
    scr_guiContainerChildAdd(global.guiBaseContainerHidden, id);
    scr_guiControllerInteractiveRemove(id);
}
