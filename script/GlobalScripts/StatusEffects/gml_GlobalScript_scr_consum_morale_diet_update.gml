function scr_consum_morale_diet_update()
{
    if (bMoraleDiet == 0)
        exit;
    
    if (ds_map_exists(attributes_data, "MoraleDiet"))
    {
        var _diet_key = object_get_name(object_index);
        var _diet_penalty = scr_psy_diet_penalty_get(_diet_key);
        ds_map_replace(attributes_data, "MoraleDiet", bMoraleDiet + _diet_penalty);
    }
}
