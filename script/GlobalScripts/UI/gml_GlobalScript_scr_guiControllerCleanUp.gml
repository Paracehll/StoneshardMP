function scr_guiControllerCleanUp()
{
    interactiveList = __dsDebuggerListDestroy(interactiveList);
    interactiveAddList = __dsDebuggerListDestroy(interactiveAddList);
    interactiveAddCount = 0;
    interactiveRemoveList = __dsDebuggerListDestroy(interactiveRemoveList);
    interactiveRemoveCount = 0;
    interactiveFocusList = __dsDebuggerListDestroy(interactiveFocusList);
}
