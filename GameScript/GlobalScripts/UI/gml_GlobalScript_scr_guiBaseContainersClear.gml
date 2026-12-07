function scr_guiBaseContainersClear()
{
    scr_guiContainerChildrenDestroy(global.guiBaseContainerVisible);
    scr_guiContainerChildrenDestroy(global.guiBaseContainerHidden);
    scr_guiContainerChildrenDestroy(global.guiBaseContainerSideLeft);
    scr_guiContainerChildrenDestroy(global.guiBaseContainerSideTop);
    scr_guiContainerChildrenDestroy(global.guiBaseContainerSideRight);
    scr_guiContainerChildrenDestroy(global.guiBaseContainerSideBottom);
    scr_guiContainerChildrenDestroy(global.guiBaseContainerSideCenter);
    scr_guiContainerChildrenDestroy(global.guiBaseContainerGlobalmap);
    
    with (global.guiController)
    {
        for (var _i = 0; _i < interactiveListCount; _i++)
        {
            __dsDebuggerListClear(ds_list_find_value(interactiveList, _i));
            __dsDebuggerListClear(ds_list_find_value(interactiveAddList, _i));
            __dsDebuggerListClear(ds_list_find_value(interactiveRemoveList, _i));
        }
        
        interactiveAddRebuild = false;
        interactiveRemoveRebuild = false;
    }
}
