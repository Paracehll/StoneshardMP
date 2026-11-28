function scr_questItemRetrievalInit(arg0, arg1)
{
    item_retrieval_quest = arg0;
    item_retrieval_task = arg1;
    scr_questItemRetrievalUpdateInfo();
}

function scr_questItemRetrievalUpdateInfo()
{
    with (o_inv_slot)
    {
        if (item_retrieval_quest == -4 || !scr_quest_get_active(item_retrieval_quest))
            continue;
        
        var _quest = scr_quest_get(item_retrieval_quest);
        
        if (__is_undefined(_quest) || _quest == -4)
        {
            print_e("Unknown item retrieval quest id", item_retrieval_quest);
        }
        else
        {
            var _retrieval_task = item_retrieval_task;
            
            if (_retrieval_task == -4 && is_string(ds_map_find_value(_quest, "CurrentTask")))
                _retrieval_task = ds_map_find_value(_quest, "CurrentTask");
            
            var _task_list = ds_map_find_value(_quest, "Tasks");
            var _task_list_size = ds_list_size(_task_list);
            
            for (var i = 0; i < _task_list_size; i += 5)
            {
                if (ds_list_find_value(_task_list, i + 0) == _retrieval_task)
                {
                    var _target = ds_list_find_value(_task_list, i + 4);
                    var _base = scr_journalGetTarget(i, _task_list, true, 0, _quest);
                    ds_list_set(_target, 0, "Absolute_Coordinate");
                    ds_list_set(_target, 1, global.playerGridX);
                    ds_list_set(_target, 2, global.playerGridY);
                }
            }
        }
    }
}
