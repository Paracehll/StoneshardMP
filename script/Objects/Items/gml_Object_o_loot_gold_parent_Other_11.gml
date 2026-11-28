if (is_new && __is_undefined(ds_map_find_value(data, "Main")))
    ds_map_add_list(data, "Main", __dsDebuggerListCreate());
