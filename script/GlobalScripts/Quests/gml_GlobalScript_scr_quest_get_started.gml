function scr_quest_get_started(arg0)
{
    var _quest = scr_quest_get(arg0);
    
    if (!__is_undefined(_quest))
        return ds_map_find_value(_quest, "IsStarted");
    
    return false;
}
