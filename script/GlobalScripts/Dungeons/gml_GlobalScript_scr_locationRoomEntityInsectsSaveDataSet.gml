function scr_locationRoomEntityInsectsSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        if (roomEntityType != "static")
        {
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", x);
        }
    }
}
