function scr_quest_debug_next_target(arg0)
{
    var _questId = ds_map_find_value(arg0, "Name");
    scr_quest_next_target(_questId);
}
