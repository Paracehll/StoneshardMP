global.catacombs = ds_list_find_value(global.crypts, 0);

with (scr_guiCreateSimple(global.guiBaseContainerVisible, 6765))
    text = ds_map_find_value(global.location_titles, "Archives");
