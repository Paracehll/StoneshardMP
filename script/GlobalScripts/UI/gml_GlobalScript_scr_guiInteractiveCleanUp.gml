function scr_guiInteractiveCleanUp()
{
    guiInteractiveStatesList = __dsDebuggerListDestroy(guiInteractiveStatesList);
    guiCleanedUp = true;
}
