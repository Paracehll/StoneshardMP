if (map != -4)
{
    var _questId = ds_map_find_value(map, "Name");
    var _wasComplete = scr_quest_get_complete(_questId);
    var _taskName = ds_map_find_value(map, "CurrentTask");
    
    if (is_string(_taskName) && !_wasComplete)
    {
        scr_dialogue_debug_case_handle_task(_taskName);
        var _task_definition = scr_quest_definition_get_task(_questId, _taskName);
        
        if (!__is_undefined(_task_definition))
            _task_definition.evaluate_debug_case();
    }
    
    scr_quest_debug_next_target(map);
    
    with (o_journalTabButton)
    {
        if (index == 0)
        {
            is_activate = true;
            event_user(0);
        }
    }
}
