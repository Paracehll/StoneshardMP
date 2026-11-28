function scr_consum_food_choose_plate(arg0 = i_index, arg1 = false)
{
    if ((arg0 > 0 && object_is_ancestor(object_index, o_inv_dish_with_plates)) || object_is_ancestor(object_index, o_loot_dish_with_plate))
    {
        switch (arg0)
        {
            case 1:
                plate = "wooden_bowl";
                break;
            
            case 2:
                plate = "clay_plate";
                break;
            
            case 3:
                plate = "silver_plate";
                break;
            
            case 4:
                plate = "golden_plate";
                break;
            
            case 5:
                plate = "wooden_plate";
                break;
        }
        
        if (!arg1)
        {
            base_price += ds_map_find_value(ds_map_find_value(global.consum_stat_data, plate), "Price");
            price = base_price;
            Material = ds_map_find_value(ds_map_find_value(global.consum_stat_data, plate), "Material");
            ds_map_set(data, "Material", Material);
            plate = __asset_get_index("o_inv_" + plate);
        }
        else
        {
            plate = __asset_get_index("o_loot_" + plate);
        }
    }
}
