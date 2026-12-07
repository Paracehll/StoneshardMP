collectionOfStatisticsMode = o_dungeon_observer.collectionOfStatistics;
countTime = get_timer();
staticMap = __dsDebuggerMapCreate();
logArray = array_create(0);
statstic = array_create(0);
currentTime = 0;
generationTime = 0;
drawIndex = 0;
leftPanelMaxWidth = 0;
leftPanelMaxHeight = 0;
rightPanelMaxWidth = 0;
rightPanelMaxHeight = 0;
canManualRestart = false;

RestartStatistic = function(arg0)
{
    currentTime = arg0;
    
    with (o_dungeon_observer)
    {
        startTime = get_timer();
        
        if (restartCount == numberOfRestart)
        {
            numberOfRestart = 0;
            collectionOfStatistics = false;
            other.collectionOfStatisticsMode = false;
            array_delete(restartValuesArray, 0, 1);
            canDrawStatistic = true;
            other.canManualRestart = true;
            
            with (loading)
                instance_destroy();
            
            ShowStatistic();
            exit;
        }
        
        array_push(restartValuesArray, other.currentTime);
        restartCount++;
        __show_debug_message("seed:" + string(o_dungeon_controller.settings.Seed));
        __show_debug_message("time:" + string(o_dungeon_controller.generationTime));
        __show_debug_message("restartCount:" + string(restartCount));
        global.uniqueElementArhive = -4;
        global.uniqueElement = -4;
    }
    
    floorRoomsList = __dsDebuggerListDestroy(floorRoomsList);
    scr_dungeonManualRestart();
};

StartStat = function()
{
    with (o_dungeon_observer)
    {
        if (canDrawStatistic)
        {
            canDrawStatistic = false;
            collectionOfStatistics = false;
            restartValuesArray = array_create(0);
            restartCount = 0;
        }
        else
        {
            loading = scr_loadingCreate(-4, ds_list_find_value(global.other_hover, 22));
            collectionOfStatistics = true;
            other.RestartStatistic(other.generationTime);
        }
    }
};

GetGraphInfo = function()
{
    var nodeInfo = array_create(0);
    var _visitedNode = __dsDebuggerMapCreate();
    var _visitedNodeList = __dsDebuggerListCreate();
    var _stack = ds_stack_create();
    var _directions = ["north", "west", "east", "south"];
    ds_stack_push(_stack, "0");
    ds_map_add(_visitedNode, "0", true);
    array_push(nodeInfo, ds_map_find_value(floorGraph, "0"));
    
    while (!ds_stack_empty(_stack))
    {
        var _currentNode = ds_stack_top(_stack);
        var _neighbors = ds_map_find_value(floorGraph, _currentNode);
        var _found = false;
        
        for (var i = 0; i < 4; i++)
        {
            var _direction = _directions[i];
            var _neighbor = ds_map_find_value(_neighbors, _direction);
            
            if (!__is_undefined(_neighbor) && !ds_map_exists(_visitedNode, _neighbor))
            {
                ds_stack_push(_stack, _neighbor);
                array_push(nodeInfo, ds_map_find_value(floorGraph, _neighbor));
                ds_map_add(_visitedNode, _neighbor, true);
                _found = true;
                break;
            }
        }
        
        if (!_found)
            ds_stack_pop(_stack);
    }
    
    _visitedNode = __dsDebuggerMapDestroy(_visitedNode);
    _visitedNodeList = __dsDebuggerListDestroy(_visitedNodeList);
    _stack = ds_stack_destroy(_stack);
    return nodeInfo;
};
