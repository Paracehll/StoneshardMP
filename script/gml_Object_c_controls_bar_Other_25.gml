event_inherited();

switch (guiInteractiveState)
{
    case 22:
        if (active && !position_meeting(global.guiMouseX, global.guiMouseY, id))
            active = false;
}
