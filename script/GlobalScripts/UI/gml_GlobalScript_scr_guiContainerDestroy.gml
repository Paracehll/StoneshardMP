function scr_guiContainerDestroy()
{
    scr_guiContainerChildrenDestroy(id);
    scr_guiContainerChildRemove(guiParent, id);
    guiDestroyed = true;
}
