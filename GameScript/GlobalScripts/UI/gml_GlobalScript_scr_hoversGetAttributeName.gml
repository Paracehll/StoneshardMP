function scr_hoversGetAttributeName(arg0, arg1 = global.attribute)
{
    return ds_map_find_value_ext(arg1, arg0, "attributeKey[" + string(arg0) + "]");
}
