function scr_add_atr_percent()
{
    for (var i = 0; i < argument_count; i++)
        ds_map_add(global.attribute_percent, argument[i], "%");
}
