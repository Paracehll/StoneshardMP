function scr_list_destructor()
{
    for (var i = 0; i < argument_count; i++)
    {
        if (ds_exists(argument[i], ds_type_list))
            __dsDebuggerListDestroy(argument[i]);
    }
}
