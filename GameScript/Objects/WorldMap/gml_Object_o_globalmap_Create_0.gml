event_inherited();
mapInteractiveState = -1;
mapWidth = global.worldWidth * 52;
mapHeight = global.worldHeight * 52;
mapOffsetX = 0;
mapOffsetY = 0;
mapOffsetNextX = 0;
mapOffsetNextY = 0;
mapOffsetPreviousX = -1;
mapOffsetPreviousY = -1;
mapOffsetSpeed = 0;
mapTargetGridX = -4;
mapTargetGridY = -4;
mapTargetX = -1;
mapTargetY = -1;
spaceSize = 10;
drag = false;
edge = false;
journal = -4;
fullscreen = false;
fullscreenButton = -4;
togglePanelsButton = -4;
legendRender = -4;
controlsRender = -4;
music_snd = -4;
highlightsContainer = scr_guiCreateContainer(id, 85);
marksContainer = scr_guiCreateContainer(id, 85);

with (o_gui_button_map)
    actionKeyNoCheck = true;

instance_destroy(o_gui_context);
scr_stop_player();
var _scaleMinX = ceil((global.cameraWidth / mapWidth) * 10) / 10;
var _scaleMinY = ceil((global.cameraHeight / mapHeight) * 10) / 10;
mapScaleMin = max(0.5, _scaleMinX, _scaleMinY);
mapScaleMax = 1;
global.glmapScale = clamp(global.glmapScale, mapScaleMin, mapScaleMax);
mapScale = global.glmapScale;
mapScalePrevious = mapScale;
mapScaleNext = mapScale;
mapScaleSpeed = 0;
mapScaleMouseX = 0;
mapScaleMouseY = 0;
dayNightColorArray = [255, 255, 255];
dayNightColor = 16777215;
interactive = -4;
cutscene = -4;
background = scr_guiCreateSimple(id, 1058);
blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
var _timer = get_timer();
seaCloudsSpeedMultiplier = 1;
seaCloudsSpeedMultiplierNext = 1;
seaRender = scr_guiCreateContainer(id, 9531);
cloudsRender = scr_guiCreateContainer(id, 1603);
interactiveOverlay = scr_guiCreateContainer(id, 5380);
__show_debug_message("[GLOBALMAP] Sea and clouds renders time elapsed: " + string(get_timer() - _timer));
_timer = get_timer();
var _worldCell = 52 * mapScale;
var _cellsX = global.worldWidth;
var _cellsY = global.worldHeight;
var _renderCellsX = 10;
var _renderCellsY = 10;
var _surfaceWidth = _renderCellsX * 52;
var _surfaceHeight = _renderCellsY * 52;
var _rendersX = ceil(mapWidth / _surfaceWidth);
var _rendersY = ceil(mapHeight / _surfaceHeight);
mapPartsContainer = scr_guiCreateContainer(id, 85, 0, 0, 0, 2);
fogPartsContainer = scr_guiCreateContainer(id, 85, 0, 0, 0, 2);

for (var _i = 0; _i < _rendersX; _i++)
{
    for (var _j = 0; _j < _rendersY; _j++)
    {
        var _mapRender = scr_guiCreateContainer(mapPartsContainer, 5272);
        var _fogRender = scr_guiCreateContainer(fogPartsContainer, 9538);
        var _startGridX = _renderCellsX * _i;
        var _endGridX = _startGridX + min(_renderCellsX, _cellsX - _startGridX);
        var _startGridY = _renderCellsY * _j;
        var _endGridY = _startGridY + min(_renderCellsY, _cellsY - _startGridY);
        var _numberKey = "[" + string(_i) + "," + string(_j) + "]";
        
        with (_mapRender)
        {
            number = _numberKey;
            key = "cache_part" + _numberKey;
            drawScale = other.mapScale;
            startGridX = max(0, _startGridX - 1);
            endGridX = _endGridX;
            startGridY = max(0, _startGridY - 1);
            endGridY = _endGridY;
        }
        
        with (_fogRender)
        {
            number = _numberKey;
            key = "cache_fog" + _numberKey;
            keyPaper = "cache_paper" + _numberKey;
            keyPaperMask = "cache_paperMask" + _numberKey;
            drawScale = other.mapScale;
            startGridX = max(0, _startGridX - 1);
            endGridX = _endGridX;
            startGridY = max(0, _startGridY - 1);
            endGridY = _endGridY;
        }
    }
}

scr_guiContainerChildrenSpaceUpdate(mapPartsContainer, -_worldCell, -_worldCell);
scr_guiContainerChildrenSpaceUpdate(fogPartsContainer, -_worldCell, -_worldCell);
scr_guiContainerSizeMaxUpdate(mapPartsContainer, 999999, (mapHeight + 10) * mapScale);
scr_guiContainerSizeMaxUpdate(fogPartsContainer, 999999, (mapHeight + 10) * mapScale);
__show_debug_message("[GLOBALMAP] Part and fog renders time elapsed: " + string(get_timer() - _timer));
_timer = get_timer();
var _worldWidth = global.worldWidth;
var _worldHeight = global.worldHeight;
var _playerGridX = global.playerGridX;
var _playerGridY = global.playerGridY;

for (var _i = 0; _i < _worldWidth; _i++)
{
    for (var _j = 0; _j < _worldHeight; _j++)
    {
        if (_i != _playerGridX || _j != _playerGridY)
        {
            var _mark = scr_glmap_getMark(_i, _j);
            
            if (_mark != -1)
            {
                var _cleared = sprite_get_number(_mark) > 1 && scr_globaltile_get("isClear", _i, _j, false);
                scr_globalmapMarkCreate(1592, _mark, _cleared, _i, _j, 26, 26);
            }
        }
        
        if (scr_glmap_hasSleepingPlace(_i, _j))
            scr_globalmapMarkCreate(1592, 14600, 0, _i, _j, 11, 10);
    }
}

__show_debug_message("[GLOBALMAP] Location marks time elapsed: " + string(get_timer() - _timer));
_timer = get_timer();
var _caravanGridX = ds_map_find_value_ext(global.caravanDataMap, "gridX", -1);
var _caravanGridY = ds_map_find_value_ext(global.caravanDataMap, "gridY", -1);
var _playerMarkID = -4;
var _caravanMarkID = -4;

with (scr_globalmapMarkCreate(6249, 8989, 0, global.playerGridX, global.playerGridY, 26, 26))
    _playerMarkID = id;

if (_caravanGridX != -1 && _caravanGridY != -1)
{
    if (global.playerGridX != _caravanGridX || global.playerGridY != _caravanGridY)
        _caravanMarkID = scr_globalmapMarkCreate(6249, 16889, 0, _caravanGridX, _caravanGridY, 26, 26);
}

if (_playerMarkID != -4)
{
    with (_playerMarkID)
        simpleHoverText = ds_map_find_value(global.char_name, scr_atr("nameKey"));
}

if (_caravanMarkID != -4)
{
    with (_caravanMarkID)
    {
        var _caravanCooldownTime = scr_caravanCooldownGetTurns() * 30;
        sprite_index = s_glmap_mark_Caravan;
        simpleHoverText = ds_map_find_value_ext(global.location_titles, "CaravanMark", "CaravanMark");
        
        if (_caravanCooldownTime > 0)
        {
            _caravanCooldownTime = math_round(_caravanCooldownTime / 3600);
            simpleHoverText += ("\n~w~⧗" + scr_actionsLogGetSpace() + scr_timeFormat(_caravanCooldownTime, 2) + "~/~");
        }
    }
}

__show_debug_message("[GLOBALMAP] Player marks time elapsed: " + string(get_timer() - _timer));
_timer = get_timer();
var _diaryMap = o_diary.map;
var _targetsList = __dsDebuggerListCreate();
var _questsList = ds_map_find_value(global.journalDataMap, "questsList");
var _questsListSize = ds_list_size(_questsList);
var _questsDataArray = [];
var _questsDataArrayLength = 0;

for (var _q = 0; _q < _questsListSize; _q++)
{
    var _questKey = ds_list_find_value(_questsList, _q);
    var _questMap = ds_map_find_value(global.questsDataMap, _questKey);
    var _questName = questText(ds_map_find_value(_questMap, "Name"));
    var _targetsListSize = 0;
    scr_journalGetTargets(_targetsList, ds_map_find_value(_questMap, "Tasks"), true, _questMap);
    _targetsListSize = ds_list_size(_targetsList);
    
    for (var _t = 0; _t < _targetsListSize; _t++)
    {
        var _targetDataArray = ds_list_find_value(_targetsList, _t);
        var _targetProgress = _targetDataArray[1];
        var _targetProgressMax = _targetDataArray[2];
        var _targetCoordsArray = _targetDataArray[4];
        var _targetCoordsArrayLength = array_length(_targetCoordsArray);
        
        if (_targetProgress != -2 && _targetProgress != _targetProgressMax && _targetCoordsArrayLength > 0)
        {
            var _targetQuestDataArray, _targetGridX, _targetGridY;
            
            for (var _i = 0; _i < _targetCoordsArrayLength; _i += 2)
            {
                _targetGridX = _targetCoordsArray[_i];
                _targetGridY = _targetCoordsArray[_i + 1];
                _targetQuestDataArray = -4;
                
                for (var _j = 0; _j < _questsDataArrayLength; _j++)
                {
                    var _questDataArray = _questsDataArray[_j];
                    
                    if (_questDataArray[0] == _targetGridX && _questDataArray[1] == _targetGridY && _questDataArray[2] == _questKey)
                    {
                        _targetQuestDataArray = _questDataArray;
                        break;
                    }
                }
            }
            
            if (!is_array(_targetQuestDataArray))
            {
                _targetQuestDataArray = [_targetGridX, _targetGridY, _questKey, _questMap == _diaryMap, _questName, ""];
                _questsDataArray[_questsDataArrayLength] = _targetQuestDataArray;
                _questsDataArrayLength++;
            }
            
            var _questTargets = _targetQuestDataArray[5];
            
            if (string_length(_questTargets))
                _questTargets += "\n";
            
            _questTargets += (" - " + _targetDataArray[0]);
            _targetQuestDataArray[5] = _questTargets;
        }
    }
}

var _contractsList = ds_map_find_value(global.journalDataMap, "contractsList");
var _contractsListSize = ds_list_size(_contractsList);
var _contractsDataArray = [];
var _contractsDataArrayLength = 0;

for (var _c = 0; _c < _contractsListSize; _c++)
{
    var _contractIndex = ds_list_find_value(_contractsList, _c);
    var _contractMap = scr_contract_get_map(_contractIndex);
    var _contractName = scr_contract_find_text(ds_map_find_value(_contractMap, "contract_id"), 1);
    var _targetsListSize = 0;
    scr_journalGetTargets(_targetsList, ds_map_find_value(_contractMap, "Targets"), false, _contractMap);
    _targetsListSize = ds_list_size(_targetsList);
    
    for (var _t = 0; _t < _targetsListSize; _t++)
    {
        var _targetDataArray = ds_list_find_value(_targetsList, _t);
        var _targetProgress = _targetDataArray[1];
        var _targetProgressMax = _targetDataArray[2];
        var _targetCoordsArray = _targetDataArray[4];
        var _targetCoordsArrayLength = array_length(_targetCoordsArray);
        
        if (_targetProgress != -2 && _targetProgress < _targetProgressMax && _targetCoordsArrayLength > 0)
        {
            for (var _i = 0; _i < _targetCoordsArrayLength; _i += 2)
            {
                var _targetGridX = _targetCoordsArray[_i];
                var _targetGridY = _targetCoordsArray[_i + 1];
                var _targetContractDataArray = -4;
                
                for (var _j = 0; _j < _contractsDataArrayLength; _j++)
                {
                    var _contractDataArray = _contractsDataArray[_j];
                    
                    if (_contractDataArray[0] == _targetGridX && _contractDataArray[1] == _targetGridY && _contractDataArray[2] == _contractIndex)
                    {
                        _targetContractDataArray = _contractDataArray;
                        break;
                    }
                }
                
                if (!is_array(_targetContractDataArray))
                {
                    _targetContractDataArray = [_targetGridX, _targetGridY, _contractIndex, _contractMap == _diaryMap, _contractName, ""];
                    _contractsDataArray[_contractsDataArrayLength] = _targetContractDataArray;
                    _contractsDataArrayLength++;
                }
                
                var _contractTargets = _targetContractDataArray[5];
                
                if (string_length(_contractTargets))
                    _contractTargets += "\n";
                
                _contractTargets += (" - " + _targetDataArray[0]);
                _targetContractDataArray[5] = _contractTargets;
            }
        }
    }
}

_targetsList = __dsDebuggerListDestroy(_targetsList);
var _tasksIterableArray = [_questsDataArray, _contractsDataArray];
var _tasksIterableArrayLength = array_length(_tasksIterableArray);

for (var _i = 0; _i < _tasksIterableArrayLength; _i++)
{
    var _tasksDataArray = _tasksIterableArray[_i];
    var _tasksDataArrayLength = array_length(_tasksDataArray);
    
    for (var _j = 0; _j < _tasksDataArrayLength; _j++)
    {
        var _taskDataArray = _tasksDataArray[_j];
        var _taskGridX = _taskDataArray[0];
        var _taskGridY = _taskDataArray[1];
        var _taskKeyIndex = _taskDataArray[2];
        var _taskDiaryActive = _taskDataArray[3];
        var _taskName = scr_stringTransform(_taskDataArray[4], true);
        var _taskTargets = _taskDataArray[5];
        var _markID = scr_globalmapMarkFind(6249, 12505, _taskGridX, _taskGridY);
        
        if (_markID == -4)
            _markID = scr_globalmapMarkCreate(6249, 12505, 0, _taskGridX, _taskGridY, 26, 6);
        
        with (_markID)
        {
            var _taskText = "";
            
            if (_taskDiaryActive)
            {
                image_index = 1;
                _taskText += ("~y~" + _taskName + "~/~");
                _taskText += ("\n" + _taskTargets);
                simpleHoverText = (simpleHoverText == "N/A") ? _taskText : (_taskText + "\n\n" + simpleHoverText);
            }
            else
            {
                _taskText += ("~w~" + _taskName + "~/~");
                _taskText += ("\n" + _taskTargets);
                simpleHoverText = (simpleHoverText == "N/A") ? _taskText : (simpleHoverText + "\n\n" + _taskText);
            }
        }
    }
}

__show_debug_message("[GLOBALMAP] Tasks marks time elapsed: " + string(get_timer() - _timer));
_timer = get_timer();
var _userMarksList = global.globalmapUserMarksList;
var _userMarksListSize = ds_list_size(_userMarksList);

for (var _i = 0; _i < _userMarksListSize; _i += 4)
{
    var _mark = __asset_get_index(ds_list_find_value(_userMarksList, _i));
    var _index = ds_list_find_value(_userMarksList, _i + 1);
    var _x = ds_list_find_value(_userMarksList, _i + 2);
    var _y = ds_list_find_value(_userMarksList, _i + 3);
    var _gridX = _x div 52;
    var _gridY = _y div 52;
    var _offsetX = _x - (_gridX * 52);
    var _offsetY = _y - (_gridY * 52);
    
    with (scr_globalmapMarkCreate(1402, _mark, _index, _gridX, _gridY, _offsetX, _offsetY))
        percent = 100;
}

__show_debug_message("[GLOBALMAP] User marks time elapsed: " + string(get_timer() - _timer));
