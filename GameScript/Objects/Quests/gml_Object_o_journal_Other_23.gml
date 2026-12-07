var _leftContainerWidth = leftContainerWidth - 14;
var _leftContainerHeight = leftContainerHeight;
var _rightContainerWidth = rightContainerWidth - 14;
var _rightContainerHeight = rightContainerHeight;
var _spaceSize = 2;
var _buttonWidth = _leftContainerWidth - (_spaceSize * 2);
drawLeftTrackVertical = true;
drawRightTrackVertical = true;
scr_guiContainerChildrenSpaceUpdate(leftContainer, 0, 0);
scr_guiContainerSpaceUpdate(leftContainer, _spaceSize, _spaceSize, _spaceSize, _spaceSize);
scr_guiContainerVisibleAreaUpdate(leftContainer, _leftContainerWidth, _leftContainerHeight);
scr_guiContainerVisibleAreaUpdate(rightContainer, _rightContainerWidth, _rightContainerHeight);
scr_journalStatsButtonCreate(leftContainer, _buttonWidth, "kills");
scr_journalStatsButtonCreate(leftContainer, _buttonWidth, "combat");
scr_journalStatsButtonCreate(leftContainer, _buttonWidth, "economy");
scr_journalStatsButtonCreate(leftContainer, _buttonWidth, "tasks");
scr_journalStatsButtonCreate(leftContainer, _buttonWidth, "exploration");
scr_journalStatsButtonCreate(leftContainer, _buttonWidth, "items");

if (scr_quest_get_complete("CaravanUpgrades"))
    scr_journalStatsButtonCreate(leftContainer, _buttonWidth, "caravan");

with (scr_guiCreateContainer(rightContainer, 2532, rightContainer.depth - 1))
{
    drawAreaWidth = _rightContainerWidth;
    drawAreaHeight = _rightContainerHeight;
}

var _buttonKey = global.journalButtonKeysArray[global.journalTab[global.journalMode]];

if (_buttonKey == "N/A")
{
    with (scr_guiContainerChildrenFindNearest(leftContainer, 1222))
        event_user(0);
}
else
{
    with (o_journalStatsButton)
    {
        if (_buttonKey == key)
        {
            event_user(0);
            break;
        }
    }
}
