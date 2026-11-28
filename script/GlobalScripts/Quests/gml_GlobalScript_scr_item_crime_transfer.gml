function scr_item_crime_transfer(arg0, arg1, arg2, arg3)
{
    ds_map_replace(data, "HasOwner", arg0);
    ds_map_replace(data, "Town", arg1);
    ds_map_replace(data, "Stolen_Days", arg2);
    ds_map_replace(data, "Stolen_Days_Timestamp", arg3);
}
