function scr_quest_debug_add(arg0)
{
    var _questId = ds_map_find_value(arg0, "Name");
    var _tasks = ds_map_find_value(arg0, "Tasks");
    var _task = ds_list_find_value(_tasks, 0);
    
    if (!scr_quest_get_started(_questId))
    {
        scr_quest_start(_questId);
        scr_quest_set_progress(_questId, _task, 0);
        scr_dialogue_debug_case_handle_task(_task);
        var _task_definition = scr_quest_definition_get_task(_questId, _task);
        
        if (!__is_undefined(_task_definition))
            _task_definition.evaluate_debug_case();
    }
}
