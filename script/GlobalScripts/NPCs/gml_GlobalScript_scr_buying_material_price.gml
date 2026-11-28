function scr_buying_material_price()
{
    for (var i = 0; i < argument_count; i += 2)
    {
        ds_list_add(buying_loot_material, argument[i], argument[i + 1]);
        
        if (argument[i] == "leather")
            ds_list_add(buying_loot_material, "leather2", argument[i + 1]);
    }
}
