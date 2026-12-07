event_inherited();
contentSpaceX = 10;
contentSpaceY = 10;
spaceWidth = 5;
spaceHeight = 0;
visibleOffsetX = 0;
visibleOffsetY = 0;
hiddenOffsetX = 0;
hiddenOffsetY = 0;
markWidth = 0;
markHeight = 0;
partsDataArray = [8989, ds_map_find_value_ext(global.char_name, scr_atr("nameKey"), "N/A"), 14600, ds_map_find_value_ext(global.location_titles, "SaveMark", "N/A"), 16926, ds_map_find_value_ext(global.location_titles, "PointOfInterest", "N/A"), 10540, ds_map_find_value_ext(global.location_titles, "Camp", "N/A"), 16240, ds_map_find_value_ext(global.location_titles, "CreatureDen", "N/A"), 7887, ds_map_find_value_ext(global.location_titles, "Cave", "N/A"), 7730, ds_map_find_value_ext(global.location_titles, "RoadCart", "N/A"), 15210, ds_map_find_value_ext(global.location_titles, "RoadAltar", "N/A"), choose(1311, 6540, 15479, 12418, 8253, 3560, 13477), ds_map_find_value_ext(global.location_titles, "HuntingGrounds", "N/A"), 12505, ds_map_find_value_ext(global.location_titles, "QuestMark", "N/A")];

if (ds_map_find_value(global.caravanDataMap, "gridX") != -1 && ds_map_find_value(global.caravanDataMap, "gridY") != -1)
    array_push(partsDataArray, 16889, ds_map_find_value_ext(global.location_titles, "CaravanMark", "N/A"));

partsDataArrayLength = array_length(partsDataArray);
