var _questsList = ds_map_find_value(global.journalDataMap, "questsList");
var _questsListSize = ds_list_size(_questsList);
var _contractsList = ds_map_find_value(global.journalDataMap, "contractsList");
var _contractsListSize = ds_list_size(_contractsList);
var _tasksCompletedList = ds_map_find_value(global.journalDataMap, "tasksCompletedList");
var _tasksCompletedListSize = ds_list_size(_tasksCompletedList);
var _tasksFailedList = ds_map_find_value(global.journalDataMap, "tasksFailedList");
var _tasksFailedListSize = ds_list_size(_tasksFailedList);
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

if (global.debugQuest)
{
    plusButton = scr_guiCreateInteractive(id, 1465, depth - 35, (rightContainerX + rightContainerWidth) - 20, rightContainerY);
    var _addQuestsArray = scr_quest_get_not_starting_quest();
    var _addQuestsArraySize = array_length(_addQuestsArray);
    scr_guiContainerChildrenSpaceUpdate(addQuestLeftContainer, 0, 0);
    scr_guiContainerSpaceUpdate(addQuestLeftContainer, _spaceSize, _spaceSize, _spaceSize, _spaceSize);
    scr_guiContainerVisibleAreaUpdate(addQuestLeftContainer, addQuestContainerWidth, addQuestContainerHeight);
    var _addQuestsContainer = scr_guiCreateContainer(addQuestLeftContainer, 85, addQuestLeftContainer.depth, 0, -20, 2);
    scr_journalTitleCreate(_addQuestsContainer, _buttonWidth, "Список квестов");
    
    for (var _i = 0; _i < _addQuestsArraySize; _i++)
        scr_journalTaskButtonCreate(_addQuestsContainer, _buttonWidth, _addQuestsArray[_i], true, true, true);
}

if (_questsListSize)
{
    var _questsContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
    scr_journalTitleCreate(_questsContainer, _buttonWidth, ds_list_find_value(global.journal_text, 7));
    var _i = _questsListSize - 1;
    
    while (_i >= 0)
    {
        var _key = ds_list_find_value(_questsList, _i);
        var _questMap = ds_map_find_value(global.questsDataMap, _key);
        scr_journalTaskButtonCreate(_questsContainer, _buttonWidth, _questMap, true);
        _i--;
    }
}

if (_contractsListSize)
{
    var _contractsContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
    scr_journalTitleCreate(_contractsContainer, _buttonWidth, ds_list_find_value(global.journal_text, 8));
    var _i = _contractsListSize - 1;
    
    while (_i >= 0)
    {
        var _index = ds_list_find_value(_contractsList, _i);
        var _contractMap = scr_contract_get_map(_index);
        scr_journalTaskButtonCreate(_contractsContainer, _buttonWidth, _contractMap);
        _i--;
    }
}

if (_tasksCompletedListSize)
{
    var _tasksCompletedContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
    scr_journalTitleCreate(_tasksCompletedContainer, _buttonWidth, ds_list_find_value(global.journal_text, 11));
    var _i = _tasksCompletedListSize - 1;
    
    while (_i >= 0)
    {
        var _taskIndexKey = ds_list_find_value(_tasksCompletedList, _i);
        var _quest = is_string(_taskIndexKey);
        var _map = _quest ? ds_map_find_value(global.questsDataMap, _taskIndexKey) : scr_contract_get_map(_taskIndexKey);
        scr_journalTaskButtonCreate(_tasksCompletedContainer, _buttonWidth, _map, _quest, false);
        _i--;
    }
}

if (_tasksFailedListSize)
{
    var _tasksFailedContainer = scr_guiCreateContainer(leftContainer, 85, leftContainer.depth, 0, 0, 2);
    scr_journalTitleCreate(_tasksFailedContainer, _buttonWidth, ds_list_find_value(global.journal_text, 12));
    var _i = _tasksFailedListSize - 1;
    
    while (_i >= 0)
    {
        var _taskIndexKey = ds_list_find_value(_tasksFailedList, _i);
        var _quest = is_string(_taskIndexKey);
        var _map = _quest ? ds_map_find_value(global.questsDataMap, _taskIndexKey) : scr_contract_get_map(_taskIndexKey);
        scr_journalTaskButtonCreate(_tasksFailedContainer, _buttonWidth, _map, _quest, false);
        _i--;
    }
}

with (scr_guiCreateContainer(rightContainer, 6751, rightContainer.depth - 1))
{
    journal = other.id;
    drawAreaWidth = _rightContainerWidth;
    drawAreaHeight = _rightContainerHeight;
}

var _buttonKey = global.journalButtonKeysArray[global.journalTab[global.journalMode]];

if (_buttonKey == "N/A")
{
    var _diaryTask = ds_map_find_value(global.journalDataMap, "diaryTask");
    var _diaryQuest = ds_map_find_value(global.journalDataMap, "diaryQuest");
    var _diaryMap = -4;
    
    if (_diaryTask != -4)
        _diaryMap = _diaryQuest ? ds_map_find_value(global.questsDataMap, _diaryTask) : scr_contract_get_map(_diaryTask);
    
    with (o_journalTaskButton)
    {
        if (map == _diaryMap)
        {
            event_user(0);
            break;
        }
    }
}
else
{
    with (o_journalTaskButton)
    {
        if (_buttonKey == key)
        {
            event_user(0);
            break;
        }
    }
}
