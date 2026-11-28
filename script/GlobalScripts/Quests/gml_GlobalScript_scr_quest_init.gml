function scr_quest_init(arg0, arg1, arg2)
{
    var _map = __dsDebuggerMapCreate();
    ds_map_add(_map, "Name", arg0);
    ds_map_add(_map, "CurrentTask", "N/A");
    ds_map_add(_map, "CurrentDescription", "N/A");
    ds_map_add(_map, "isComplete", false);
    ds_map_add(_map, "IsStarted", false);
    ds_map_add(_map, "currentTimestamp", -4);
    ds_map_add(_map, "StartedAtTimestamp", -4);
    ds_map_add(_map, "CompletedAtTimestamp", -4);
    var _tasks = __dsDebuggerListCreate();
    
    for (var i = 0; i < array_length(arg2); i += 4)
    {
        var _coordArray = arg2[i + 3];
        var _coordList = __dsDebuggerListCreate();
        
        for (var j = 0; j < array_length(_coordArray); j++)
            ds_list_add(_coordList, _coordArray[j]);
        
        ds_list_add(_tasks, arg2[i], arg2[i + 1], -1, arg2[i + 2], _coordList);
        ds_list_mark_as_list(_tasks, ds_list_size(_tasks) - 1);
    }
    
    ds_map_add_list(_map, "Tasks", _tasks);
    ds_map_add_map(global.questsDataMap, arg0, _map);
}
