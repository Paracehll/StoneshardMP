if (categoryEvent != categoryEventPrevious)
{
    with (o_inventory_category)
    {
        if (categoryEvent == other.categoryEvent)
        {
            is_activate = false;
            image_index = 3;
        }
        else
        {
            is_activate = true;
            image_index = 0;
        }
    }
    
    categoryEventPrevious = categoryEvent;
    event_user(categoryEvent);
}
