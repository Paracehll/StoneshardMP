function scr_locationRoomEntityTriggersSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        if (roomEntityType != "static")
        {
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", x);
            image_xscale = ds_map_find_value_ext(arg1, "image_xscale", image_xscale);
            image_yscale = ds_map_find_value_ext(arg1, "image_yscale", image_yscale);
        }
    }
}
