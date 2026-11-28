function scr_guiSimpleDestroy()
{
    scr_guiContainerChildRemove(guiParent, id);
    guiDestroyed = true;
}
