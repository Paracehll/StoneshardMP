scr_guiContainerChildrenDestroy(leftContainer);
var _recipesOpenedList = -1;
var _recipesCategoriesOrderList = -1;
var _recipesCategoryOrderMap = -1;

switch (object_index)
{
    case o_craftingFoodMenu:
        _recipesOpenedList = scr_atr("recipesFoodOpened");
        _recipesCategoriesOrderList = global.recipes_food_categories_order_list;
        _recipesCategoryOrderMap = global.recipes_food_category_order_map;
        break;
    
    case o_craftingConsumsMenu:
        _recipesOpenedList = scr_atr("recipesConsumsOpened");
        _recipesCategoriesOrderList = global.recipes_consums_categories_order_list;
        _recipesCategoryOrderMap = global.recipes_consums_category_order_map;
        break;
}

var _categoriesOrderListSize = ds_list_size(_recipesCategoriesOrderList);

for (var _i = 0; _i < _categoriesOrderListSize; _i++)
{
    var _categoryKey = ds_list_find_value(_recipesCategoriesOrderList, _i);
    var _categoryOrderList = ds_map_find_value(_recipesCategoryOrderMap, _categoryKey);
    var _categoryOrderListSize = ds_list_size(_categoryOrderList);
    var _recipesArray = [];
    var _recipesArrayLength = 0;
    
    for (var _j = 0; _j < _categoryOrderListSize; _j++)
    {
        var _recipeKey = ds_list_find_value(_categoryOrderList, _j);
        
        if (ds_list_find_index(_recipesOpenedList, _recipeKey) != -1)
            array_push(_recipesArray, _recipeKey);
    }
    
    _recipesArrayLength = array_length(_recipesArray);
    
    if (_recipesArrayLength > 0)
    {
        var _categoryContainer = scr_guiCreateContainer(leftContainer, 85, depth, 0, 0, 2);
        
        with (scr_guiCreateSimple(_categoryContainer, 1921, depth - 2))
        {
            text = ds_map_find_value_ext(global.crafting_category, _categoryKey, "categoryName[" + _categoryKey + "]");
            event_user(15);
        }
        
        for (var _j = 0; _j < _recipesArrayLength; _j++)
        {
            var _recipeKey = _recipesArray[_j];
            
            with (scr_guiCreateInteractive(_categoryContainer, 6916, depth - 2))
            {
                idName = _recipeKey;
                var _componentsDataArray = scr_crafting_recipe_get_components_data(idName);
                var _componentsDataArrayLength = array_length(_componentsDataArray);
                
                for (var _k = 0; _k < _componentsDataArrayLength; _k += 3)
                    ds_list_add(check_components_list, _componentsDataArray[_k], _componentsDataArray[_k + 1], _componentsDataArray[_k + 2], false);
                
                event_user(15);
            }
        }
    }
}
