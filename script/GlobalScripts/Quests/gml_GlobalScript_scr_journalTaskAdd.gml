function scr_journalTaskAdd(arg0, arg1)
{
    if (scr_journalTaskExists(arg0, arg1) == -1)
        ds_list_add(arg0, arg1);
}
