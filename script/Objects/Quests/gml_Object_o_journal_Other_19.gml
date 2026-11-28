var _questsList = ds_map_find_value(global.journalDataMap, "questsList");
var _questsListSize = ds_list_size(_questsList);
var _contractsList = ds_map_find_value(global.journalDataMap, "contractsList");
var _contractsListSize = ds_list_size(_contractsList);
var _leftContainerWidth = leftContainerWidth - 14;
var _leftContainerHeight = leftContainerHeight;
var _rightContainerWidth = rightContainerWidth;
var _rightContainerHeight = rightContainerHeight;
var _spaceSize = 2;
var _buttonWidth = _leftContainerWidth - (_spaceSize * 2);
drawLeftTrackVertical = true;
scr_guiContainerChildrenSpaceUpdate(leftContainer, 0, 5);
scr_guiContainerSpaceUpdate(leftContainer, _spaceSize, _spaceSize, _spaceSize, _spaceSize);
scr_guiContainerVisibleAreaUpdate(leftContainer, _leftContainerWidth, _leftContainerHeight);
scr_guiContainerVisibleAreaUpdate(rightContainer, _rightContainerWidth, _rightContainerHeight);
globalmap = scr_globalmapCreate(0, false, id);

if (_questsListSize)
{
    var _questsContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
    scr_journalTitleCreate(_questsContainer, _buttonWidth, ds_list_find_value(global.journal_text, 7));
    
    for (var _i = 0; _i < _questsListSize; _i++)
    {
        var _key = ds_list_find_value(_questsList, _i);
        scr_journalMapButtonCreate(_questsContainer, _buttonWidth, ds_map_find_value(global.questsDataMap, _key), true);
    }
}

if (_contractsListSize)
{
    var _contractsContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
    scr_journalTitleCreate(_contractsContainer, _buttonWidth, ds_list_find_value(global.journal_text, 8));
    
    for (var _i = 0; _i < _contractsListSize; _i++)
    {
        var _index = ds_list_find_value(_contractsList, _i);
        scr_journalMapButtonCreate(_contractsContainer, _buttonWidth, scr_contract_get_map(_index));
    }
}
