function scr_quest_get_timestamp(arg0)
{
    var _quest = scr_quest_get(arg0);
    return ds_map_find_value(_quest, "currentTimestamp");
}
