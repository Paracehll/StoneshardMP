function scr_wep_info_add(arg0, arg1)
{
    ds_list_add(ds_map_find_value(data, arg1), arg0);
}
