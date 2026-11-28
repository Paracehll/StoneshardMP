function scr_quest_get_field(arg0, arg1)
{
    var _QuestId = arg0;
    var _map = scr_quest_get(_QuestId);
    return ds_map_find_value(_map, arg1);
}
