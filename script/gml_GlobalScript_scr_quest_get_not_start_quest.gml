function scr_quest_get_not_starting_quest()
{
    var _size = ds_map_size(global.questsDataMap);
    var _key = ds_map_find_first(global.questsDataMap);
    var _validQuestArray = array_create(0);
    
    for (var i = 0; i < _size; i++)
    {
        var _quest = ds_map_find_value(global.questsDataMap, _key);
        
        if (!ds_map_find_value(_quest, "IsStarted"))
            array_push(_validQuestArray, _quest);
        
        _key = ds_map_find_next(global.questsDataMap, _key);
    }
    
    array_sort(_validQuestArray, function(arg0, arg1)
    {
        var _lhs = scr_quest_definition_get(arg0);
        var _rhs = scr_quest_definition_get(arg1);
        var _x1 = is_struct(_lhs) ? _lhs.quest_creation_index : 9990;
        var _x2 = is_struct(_rhs) ? _rhs.quest_creation_index : 9990;
        return sign(_x1 - _x2);
    });
    return _validQuestArray;
}
