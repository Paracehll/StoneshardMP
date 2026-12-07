var _current_category = "all";

with (object_index)
{
    if (!is_activate)
    {
        is_activate = true;
        image_index = 0;
        _current_category = category;
        hoverOffsetX = 2;
        break;
    }
}

is_activate = false;
image_index = 3;
hoverOffsetX = 5;

with (owner)
{
    category = other.category;
    event_user(1);
    
    if (_current_category != category)
        event_user(5);
}
