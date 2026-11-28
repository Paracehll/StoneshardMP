function scr_guiInteractiveDestroy()
{
    scr_guiInteractiveEventUpdate(id, -4);
    scr_guiContainerChildRemove(guiParent, id);
    guiDestroyed = true;
}
