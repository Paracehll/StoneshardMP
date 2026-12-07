scr_quest_complete_until("Escape the Dungeon", "Explore the Chapel");

with (scr_guiCreateSimple(global.guiBaseContainerVisible, 6765))
    text = ds_map_find_value(global.location_titles, "CorruptedChapel");
