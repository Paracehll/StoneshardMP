event_inherited();

switch (guiInteractiveState)
{
    case 3:
        with (scrollbar)
        {
            if (alarm[1] == -1 && is_activate)
            {
                var _sensPrevious = sens;
                sens = sens / 4;
                scr_guiInteractiveEventPerform(id, other.statePerform);
                sens = _sensPrevious;
            }
        }
        
        break;
}
