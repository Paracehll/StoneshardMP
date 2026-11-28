event_inherited();
inv_object = asset_get_index("o_inv_recipe_bounty_basket_recipe");

if (variable_instance_exists(id, "data") && ds_exists(data, ds_type_map))
{
    if (global.language == 3)
        name = "随机寻宝背包图纸";
    else
        name = "Random Treasure Backpack Schematic";
    
    ds_map_replace(data, "Name", name);
}
