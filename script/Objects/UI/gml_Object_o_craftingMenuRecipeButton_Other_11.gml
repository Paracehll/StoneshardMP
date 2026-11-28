if (!active)
{
    with (o_craftingMenuRecipeButton)
        active = false;
    
    active = true;
    
    with (o_craftingMenu)
    {
        idName = other.idName;
        activeRecipeButton = other.id;
        event_user(3);
    }
}
