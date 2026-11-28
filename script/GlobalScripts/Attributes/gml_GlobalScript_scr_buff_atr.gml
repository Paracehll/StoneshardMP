function scr_buff_atr(arg0 = object_get_name(object_index), arg1 = object_get_name(object_index))
{
    name = ds_map_find_value_ext(global.buff_name_text, arg0, arg0);
    mid_text = ds_map_find_value_ext(global.buff_desc_text, arg1, "None");
    mid_text_source = mid_text;
}
