function scr_crafting_recipe_get_map(arg0)
{
    var _recipeDataMap = ds_map_find_value(global.recipes_food_data, arg0);
    
    if (!__is_undefined(_recipeDataMap))
        return _recipeDataMap;
    
    return ds_map_find_value(global.recipes_consums_data, arg0);
}
