function scr_prologue_getTitle()
{
    return ds_map_find_value_ext(global.location_titles, scr_prologue_getTitleKey(), "N/A");
}
