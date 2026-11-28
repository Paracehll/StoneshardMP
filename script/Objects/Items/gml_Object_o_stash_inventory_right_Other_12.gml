if (active)
{
    __show_debug_message("o_stash_inventory_right event_user(2)");
    
    if (closeLeftMenu)
    {
        with (o_trade_inventory)
            event_user(15);
        
        with (o_craftingMenu)
            event_user(15);
    }
    
    with (o_modificatorsMenu)
    {
        stashRightMenuActive = false;
        event_user(1);
    }
    
    with (o_invisible_skill)
    {
        play_cancel_sound = false;
        event_user(15);
    }
}

event_inherited();
