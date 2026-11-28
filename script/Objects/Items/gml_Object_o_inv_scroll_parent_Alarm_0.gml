if (is_new)
{
    i_index = ds_list_find_value(global.scrollsDataList, base_index);
    ds_map_replace(data, "i_index", i_index);
}
else
{
    i_index = ds_map_find_value(data, "i_index");
}

if (__is_undefined(i_index) || !is_real(i_index))
{
    i_index = irandom(image_number - 1);
    ds_map_replace(data, "i_index", i_index);
}

event_inherited();
