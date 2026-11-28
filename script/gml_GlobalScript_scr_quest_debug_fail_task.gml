function scr_quest_debug_fail_task(arg0)
{
    var _questId = scr_quest_get(ds_map_find_value(arg0, "Name"));
    var _taskName = ds_map_find_value(arg0, "CurrentTask");
    scr_quest_set_progress(_questId, _taskName, -2);
}
