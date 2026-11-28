if (active)
{
    __show_debug_message("o_stash_inventory_left event_user(2)");
    
    with (o_inventory)
    {
        closeLeftMenu = false;
        event_user(2);
        closeLeftMenu = true;
    }
    
    with (o_modificatorsMenu)
    {
        stashLeftMenuActive = false;
        event_user(1);
    }
    
    with (o_invisible_skill)
    {
        play_cancel_sound = false;
        event_user(15);
    }
}

event_inherited();
