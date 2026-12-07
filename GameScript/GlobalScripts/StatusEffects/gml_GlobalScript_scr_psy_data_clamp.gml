function scr_psy_data_clamp()
{
    with (o_player)
    {
        ds_map_set(psyData, "MoraleSituational", clamp(ds_map_find_value(psyData, "MoraleSituational"), 0, 50));
        ds_map_set(psyData, "MoraleDiet", clamp(ds_map_find_value(psyData, "MoraleDiet"), 0, 35));
        ds_map_set(psyData, "MoraleRest", clamp(ds_map_find_value(psyData, "MoraleRest"), 0, 15));
        ds_map_set(psyData, "SanitySituational", clamp(ds_map_find_value(psyData, "SanitySituational"), 0, 50));
        ds_map_set(psyData, "SanityLifestyle", clamp(ds_map_find_value(psyData, "SanityLifestyle"), 0, 35));
        ds_map_set(psyData, "SanityRest", clamp(ds_map_find_value(psyData, "SanityRest"), 0, 15));
    }
}
