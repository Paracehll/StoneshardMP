function scr_guiContainerCleanUp()
{
    guiChildrenList = __dsDebuggerListDestroy(guiChildrenList);
    guiCleanedUp = true;
}
