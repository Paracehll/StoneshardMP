if (!active)
{
    with (o_inventory)
    {
        closeLeftMenu = false;
        event_user(2);
        closeLeftMenu = true;
    }
    
    with (o_skillmenu)
        event_user(2);
    
    with (o_modificatorsMenu)
    {
        stashRightMenuActive = true;
        event_user(1);
    }
}

event_inherited();
