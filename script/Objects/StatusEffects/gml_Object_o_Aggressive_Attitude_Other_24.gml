if (guiInteractiveState == 4)
{
    if (!position_meeting(global.guiMouseX, global.guiMouseY, o_inv_slot))
        event_inherited();
}
else
{
    event_inherited();
    
    switch (guiInteractiveState)
    {
        case 23:
            if (is_activate)
            {
                event_user(0);
                diss = 200;
            }
            
            break;
    }
}
