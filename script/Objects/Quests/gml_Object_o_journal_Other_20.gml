var _leftContainerWidth = leftContainerWidth - 14;
var _leftContainerHeight = leftContainerHeight;
var _rightContainerWidth = rightContainerWidth - 14;
var _rightContainerHeight = rightContainerHeight;
var _spaceSize = 2;
var _buttonWidth = _leftContainerWidth - (_spaceSize * 2);
drawLeftTrackVertical = true;
drawRightTrackVertical = true;
scr_guiContainerChildrenSpaceUpdate(leftContainer, 0, 5);
scr_guiContainerSpaceUpdate(leftContainer, _spaceSize, _spaceSize, _spaceSize, _spaceSize);
scr_guiContainerVisibleAreaUpdate(leftContainer, _leftContainerWidth, _leftContainerHeight);
scr_guiContainerVisibleAreaUpdate(rightContainer, _rightContainerWidth, _rightContainerHeight);
var _magistrateContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
var _title = scr_stringTransform(ds_map_find_value(global.location_titles, "Magistrate"), true);
var _osbrookData = scr_glmap_getLocation("Osbrook");
var _mannshireData = scr_glmap_getLocation("Mannshire");
var _denbrieData = scr_glmap_getLocation("Denbrie");
var _brynnData = scr_glmap_getLocation("Brynn");
scr_journalTitleCreate(_magistrateContainer, _buttonWidth, _title, 6911);
scr_journalRepButtonCreate(_magistrateContainer, _buttonWidth, "Osbrook", _osbrookData.x, _osbrookData.y);
scr_journalRepButtonCreate(_magistrateContainer, _buttonWidth, "Mannshire", _mannshireData.x, _mannshireData.y);
scr_journalRepButtonCreate(_magistrateContainer, _buttonWidth, "Denbrie", _denbrieData.x, _denbrieData.y);
scr_journalRepButtonCreate(_magistrateContainer, _buttonWidth, "Brynn", _brynnData.x, _brynnData.y);
var _councilContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
_title = scr_stringTransform(ds_map_find_value(global.location_titles, "Council"), true);
scr_journalTitleCreate(_councilContainer, _buttonWidth, _title, 6913);
scr_journalRepButtonCreate(_councilContainer, _buttonWidth, "Aldwynn");
scr_journalRepButtonCreate(_councilContainer, _buttonWidth, "Skonfert");
scr_journalRepButtonCreate(_councilContainer, _buttonWidth, "Yostwayne");
scr_journalRepButtonCreate(_councilContainer, _buttonWidth, "Kord");
var _greyArmyContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
_title = scr_stringTransform(ds_map_find_value(global.location_titles, "GreyArmy"), true);
scr_journalTitleCreate(_greyArmyContainer, _buttonWidth, _title, 6915);
scr_journalRepButtonCreate(_greyArmyContainer, _buttonWidth, "Maen");
scr_journalRepButtonCreate(_greyArmyContainer, _buttonWidth, "Eeders");
scr_journalRepButtonCreate(_greyArmyContainer, _buttonWidth, "Forholt");
scr_journalRepButtonCreate(_greyArmyContainer, _buttonWidth, "Ratten");
var _otherFactionsContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
_title = scr_stringTransform(ds_map_find_value(global.location_titles, "otherFactions"), true);
var _willowData = scr_glmap_getLocation("RottenWillow");
scr_journalTitleCreate(_otherFactionsContainer, _buttonWidth, _title, 6917);
scr_journalRepButtonCreate(_otherFactionsContainer, _buttonWidth, "RottenWillow", _willowData.x, _willowData.y);

with (scr_guiCreateContainer(rightContainer, 6753, rightContainer.depth - 1))
{
    drawAreaWidth = _rightContainerWidth;
    drawAreaHeight = _rightContainerHeight;
}

var _buttonKey = global.journalButtonKeysArray[global.journalTab[global.journalMode]];

if (_buttonKey == "N/A")
{
    with (scr_guiContainerChildrenFindNearest(leftContainer, 6755))
        event_user(0);
}
else
{
    with (o_journalReputationButton)
    {
        if (_buttonKey == key)
        {
            event_user(0);
            break;
        }
    }
}
