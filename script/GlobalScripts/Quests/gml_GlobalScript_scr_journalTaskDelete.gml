function scr_journalTaskDelete(arg0, arg1)
{
    var _index = scr_journalTaskExists(arg0, arg1);
    
    if (_index != -1)
        ds_list_delete(arg0, _index);
}
