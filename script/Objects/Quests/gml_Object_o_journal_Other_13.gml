event_user(4);
drawLeftTrackHorizontal = false;
drawLeftTrackVertical = false;
drawRightTrackHorizontal = false;
drawRightTrackVertical = false;
scr_guiContainerChildrenDestroy(leftContainer);
scr_guiContainerChildrenDestroy(rightContainer);
scr_guiContainerLayoutTypeUpdate(leftContainer, 2);
scr_guiContainerLayoutTypeUpdate(rightContainer, 2);
scr_guiContainerChildrenSpaceUpdate(leftContainer, 0, 0);
scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 0);
scr_guiContainerSpaceUpdate(leftContainer, 0, 0, 0, 0);
scr_guiContainerSpaceUpdate(rightContainer, 0, 0, 0, 0);

if (global.debugQuest)
{
    scr_guiContainerChildrenDestroy(addQuestLeftContainer);
    var _debugQuestXOffset = (global.journalTab[global.journalMode] == 0) ? 140 : 0;
    scr_guiLayoutOffsetUpdate(id, ((global.cameraWidth - sprite_width) + _debugQuestXOffset) / 2, (global.cameraHeight - sprite_height) / 2);
}

if (globalmap != -4)
{
    instance_destroy(globalmap);
    globalmap = -4;
}

if (plusButton != -4)
{
    instance_destroy(plusButton);
    plusButton = -4;
}

with (o_journalTabButton)
{
    if (index == global.journalTab[global.journalMode])
    {
        is_activate = false;
        image_index = 2;
    }
    else
    {
        is_activate = true;
        image_index = 0;
    }
}

var _event = 8 + global.journalTab[global.journalMode];
event_user(_event);

with (leftScrollbarHorizontal)
{
    resetOffset = global.journalScrolledWidthLeftArray[global.journalTab[global.journalMode]];
    reset = true;
}

with (leftScrollbarVertical)
{
    resetOffset = global.journalScrolledHeightLeftArray[global.journalTab[global.journalMode]];
    reset = true;
}

with (rightScrollbarHorizontal)
{
    resetOffset = global.journalScrolledWidthRightArray[global.journalTab[global.journalMode]];
    reset = true;
}

with (rightScrollbarVertical)
{
    resetOffset = global.journalScrolledHeightRightArray[global.journalTab[global.journalMode]];
    reset = true;
}
