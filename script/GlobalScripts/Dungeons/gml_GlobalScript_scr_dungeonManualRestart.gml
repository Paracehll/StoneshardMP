function scr_dungeonManualRestart(arg0 = true)
{
    var _saveGraph = scr_dungeonGetSaveGraph();
    o_dungeon_observer.startTime = get_timer();
    o_dungeon_controller.canManualRestart = false;
    var _locationTag = scr_locationGenerateTag(global.playerGridX, global.playerGridY);
    
    if (arg0)
    {
        var _currentFloor = scr_dungeonGetCurrentFloorNumber();
        scr_locationRoomDelete(_locationTag, scr_locationRoomGenerateTagDungeon(_currentFloor));
        scr_dungeonUpdateRoomCountUpdate();
        var _floorGraph = ds_map_find_value(_saveGraph, "Floor" + string(o_dungeon_controller.settings.CurrentFloor));
        
        if (!__is_undefined(_floorGraph))
            __dsDebuggerMapClear(_floorGraph);
    }
    else
    {
        for (var i = 1; i < (o_dungeon_controller.settings.FloorNumber + 1); i++)
            scr_locationRoomDelete(_locationTag, scr_locationRoomGenerateTagDungeon(i));
        
        __dsDebuggerMapClear(_saveGraph);
        scr_dungeon_reset_preprocess(global.playerGridX, global.playerGridY);
        global.floor_counter = 1;
    }
    
    global.position_tag = "dungeonEnter";
    scr_dungeonRestartDungeon("Manual restart", false);
}
