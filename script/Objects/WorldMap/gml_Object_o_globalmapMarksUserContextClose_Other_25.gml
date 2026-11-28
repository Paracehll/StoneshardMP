switch (guiInteractiveState)
{
    case 22:
    case 25:
        with (guiParent)
        {
            if (alarm[0] == -1 && !position_meeting(global.guiMouseX, global.guiMouseY, id))
                event_user(15);
        }
}
