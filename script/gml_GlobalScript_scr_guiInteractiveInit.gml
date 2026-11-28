function scr_guiInteractiveInit()
{
    if (object_is_ancestor(object_index, c_GUI))
    {
        scr_guiInit();
        guiInteractiveStatesList = __dsDebuggerListCreate();
        guiInteractiveStatesCount = 0;
        guiInteractiveEvent = -4;
        guiInteractiveState = -4;
        scr_guiInteractiveEventUpdate(id, global.guiInitVarsArray[5]);
        scr_cursorInteractionSpriteInit();
    }
}
