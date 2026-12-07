switch (object_index)
{
    case o_craftingFoodMenu:
        with (activeRecipeButton)
            global.craftingFoodMenuRecipeKey = idName;
        
        with (scrollbar)
            global.craftingFoodMenuScrolledHeight = scrolledHeight;
        
        break;
    
    case o_craftingConsumsMenu:
        with (activeRecipeButton)
            global.craftingConsumsMenuRecipeKey = idName;
        
        with (scrollbar)
            global.craftingConsumsMenuScrolledHeight = scrolledHeight;
        
        break;
}
