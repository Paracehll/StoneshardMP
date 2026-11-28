if (is_activate)
{
    with (o_stash_button)
    {
        if (!is_activate)
        {
            image_index = 0;
            is_activate = true;
            break;
        }
    }
    
    is_activate = false;
    image_index = 2;
    
    with (guiParent)
    {
        event_user(3);
        stashList = other.stashList;
        event_user(4);
    }
}
