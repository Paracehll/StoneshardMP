function scr_guiControllerInit()
{
    interactiveList = __dsDebuggerListCreate();
    interactiveAddList = __dsDebuggerListCreate();
    interactiveRemoveList = __dsDebuggerListCreate();
    interactiveAddRebuild = false;
    interactiveRemoveRebuild = false;
    interactiveListCount = 38;
    
    for (var _i = 0; _i < interactiveListCount; _i++)
    {
        ds_list_add(interactiveList, __dsDebuggerListCreate());
        ds_list_mark_as_list(interactiveList, _i);
        ds_list_add(interactiveAddList, __dsDebuggerListCreate());
        ds_list_mark_as_list(interactiveAddList, _i);
        ds_list_add(interactiveRemoveList, __dsDebuggerListCreate());
        ds_list_mark_as_list(interactiveRemoveList, _i);
    }
    
    interactiveFocusID = -4;
    interactiveObjectFocus = 2679;
    interactiveObjectGlobal = 2679;
    interactiveFocusList = __dsDebuggerListCreate();
    renderStart = instance_create_depth(-50, -50, -12000, o_guiRenderStart);
    renderEnd = instance_create_depth(-50, -50, -15000, o_guiRenderEnd);
}
