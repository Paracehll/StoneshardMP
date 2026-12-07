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
scr_caravanAppearancesVerify();
scr_journalCaravanAppearancesButtonCreate(leftContainer, _buttonWidth, "base");
scr_journalCaravanAppearancesButtonCreate(leftContainer, _buttonWidth, "tent");
scr_journalCaravanAppearancesButtonCreate(leftContainer, _buttonWidth, "cart");

if (scr_caravanUpgradeIsOpen("Flagpole"))
    scr_journalCaravanAppearancesButtonCreate(leftContainer, _buttonWidth, "flag");

var _appearancesContainer = scr_guiCreateContainer(rightContainer, 8166, depth - 1, 0, 0, 1);
scr_guiContainerSizeMaxUpdate(_appearancesContainer, _rightContainerWidth);
scr_guiContainerSpaceUpdate(_appearancesContainer, 16, 16, 16, 16);
scr_guiContainerChildrenSpaceUpdate(_appearancesContainer, 15, 15);
var _buttonKey = global.journalButtonKeysArray[global.journalTab[global.journalMode]];

if (_buttonKey == "N/A")
{
    with (scr_guiContainerChildrenFindNearest(leftContainer, 2745))
        event_user(0);
}
else
{
    with (o_journalCaravanAppearancesButton)
    {
        if (_buttonKey == key)
        {
            event_user(0);
            break;
        }
    }
}
