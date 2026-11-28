if (!active)
{
    with (o_trade_inventory)
        event_user(15);
    
    with (o_character_panel)
        event_user(2);
    
    with (o_inventory)
        event_user(1);
    
    with (o_modificatorsMenu)
    {
        stashLeftMenuActive = true;
        event_user(1);
    }
}

event_inherited();
