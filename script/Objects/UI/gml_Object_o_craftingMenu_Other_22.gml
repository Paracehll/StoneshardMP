var _recipeKey = "N/A";
var _scrolledHeight = 0;

switch (object_index)
{
    case o_craftingFoodMenu:
        _recipeKey = global.craftingFoodMenuRecipeKey;
        _scrolledHeight = global.craftingFoodMenuScrolledHeight;
        break;
    
    case o_craftingConsumsMenu:
        _recipeKey = global.craftingConsumsMenuRecipeKey;
        _scrolledHeight = global.craftingConsumsMenuScrolledHeight;
        break;
}

if (_recipeKey == "N/A")
{
    activeRecipeButton = scr_guiContainerChildrenFindNearest(leftContainer, 6916);
}
else
{
    with (o_craftingMenuRecipeButton)
    {
        if (idName == _recipeKey)
        {
            other.activeRecipeButton = id;
            break;
        }
    }
}

with (activeRecipeButton)
    event_user(1);

with (scrollbar)
{
    resetOffset = global.craftingFoodMenuScrolledHeight;
    reset = true;
}
