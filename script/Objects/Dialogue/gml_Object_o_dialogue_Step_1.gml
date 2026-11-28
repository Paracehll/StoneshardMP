var _blackOverlayAlpha = 0;

with (o_black_overlay)
    _blackOverlayAlpha = image_alpha;

if (is_activate && _blackOverlayAlpha < 1)
{
    if (guiBaseParent == global.guiBaseContainerHidden)
    {
        scr_guiVisibleUpdate(id, true);
        scr_guiContainerChildAdd(global.guiBaseContainerSideBottom, id);
        scr_guiControllerInteractiveAdd(id);
    }
}
else if (guiBaseParent == global.guiBaseContainerSideBottom)
{
    scr_guiVisibleUpdate(id, false);
    scr_guiContainerChildAdd(global.guiBaseContainerHidden, id);
    scr_guiControllerInteractiveRemove(id);
}
