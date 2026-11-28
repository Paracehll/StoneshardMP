with (o_inv_slot)
{
    if (ds_map_find_value(data, "quality") == UnknownEnum.Value_5)
        scr_rerrol_item_simple(UnknownEnum.Value_1);
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_5 = 5
}
