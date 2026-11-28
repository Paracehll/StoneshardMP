event_inherited();

switch (guiInteractiveState)
{
    case 22:
        with (guiParent)
        {
            if (active && !position_meeting(global.guiMouseX, global.guiMouseY, id) && !position_meeting(global.guiMouseX, global.guiMouseY, optionsContainer))
                event_user(0);
        }
}
