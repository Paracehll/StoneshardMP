function scr_escapeButtonListAdd(arg0 = id, arg1 = 15)
{
    scr_escapeButtonListRemove(arg0);
    var _name = "N/A";
    
    with (arg0)
        _name = object_get_name(object_index);
    
    with (o_escapeButtonController)
    {
        ds_list_add(instancesList, arg0);
        ds_list_add(eventsList, arg1);
        ds_list_add(namesList, _name);
    }
}
