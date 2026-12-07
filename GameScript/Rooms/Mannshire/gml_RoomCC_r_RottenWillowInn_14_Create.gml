text = ds_map_find_value_ext(global.location_titles, "RottenWillow", "N/A");

enter_script = function()
{
    instance_create_depth(0, 0, 0, o_quest_location_trigger_CaravanPathGeneric_Visit);
};
