function scr_guiContainerInit()
{
    if (object_is_ancestor(object_index, c_GUI))
    {
        scr_guiInit();
        guiLayoutType = global.guiInitVarsArray[5];
        guiScrollbarHorizontal = global.guiInitVarsArray[6];
        guiScrollbarVertical = global.guiInitVarsArray[7];
        guiVisibleAreaUpdate = false;
        guiVisibleAreaWidth = 0;
        guiVisibleAreaHeight = 0;
        guiSpaceLeft = 0;
        guiSpaceTop = 0;
        guiSpaceRight = 0;
        guiSpaceBottom = 0;
        guiChildrenSpaceLeft = 0;
        guiChildrenSpaceTop = 0;
        guiChildrenOffsetLeft = 0;
        guiChildrenOffsetTop = 0;
        guiWidthMax = 999999;
        guiHeightMax = 999999;
        guiLayoutUpdate = false;
        guiPositionUpdate = false;
        guiChildrenList = __dsDebuggerListCreate();
        guiChildrenCount = 0;
    }
}
