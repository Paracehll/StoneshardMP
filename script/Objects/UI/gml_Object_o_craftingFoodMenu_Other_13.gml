canCraft = true;

if (idName != "fry" && idName != "salting")
{
    var _canPlace = true;
    
    with (foodContainer)
    {
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
            {
                if (place_meeting(x, y, o_inv_food_parent))
                    _canPlace = false;
            }
            
            if (!_canPlace)
            {
                other.canCraft = false;
                break;
            }
        }
    }
    
    foodSpriteIndex = canCraft ? object_get_sprite(__asset_get_index("o_inv_" + idName)) : -1;
}
else
{
    foodSpriteIndex = -1;
}

water_change = false;
item_array = [];

switch (idName)
{
    case "fry":
        canCraft = scr_cook_check_raw_ingredients();
        break;
    
    case "salting":
        canCraft = scr_cook_ingredients_salting();
        break;
    
    default:
        var _recipeDataMap = ds_map_find_value(global.recipes_food_data, idName);
        
        if (canCraft)
        {
            with (activeRecipeButton)
            {
                other.water_change = ds_list_find_value(check_components_list, 0) == "pot_water" || ds_list_find_value(check_components_list, 0) == "pot_milk";
                other.canCraft = scr_crafting_recipe_components_check(id, true);
            }
        }
        
        break;
}

event_inherited();
