function scr_escapeButtonListRemove(arg0 = id)
{
    with (o_escapeButtonController)
    {
        var _index = ds_list_find_index(instancesList, arg0);
        
        if (_index != -1)
        {
            ds_list_delete(instancesList, _index);
            ds_list_delete(eventsList, _index);
            ds_list_delete(namesList, _index);
        }
    }
}
