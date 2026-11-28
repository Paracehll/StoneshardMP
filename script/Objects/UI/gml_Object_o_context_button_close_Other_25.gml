switch (guiInteractiveState)
{
    case 20:
        if (alarm[0] == -1 && !position_meeting(global.guiMouseX, global.guiMouseY, guiParent) && !position_meeting(global.guiMouseX, global.guiMouseY, o_context_button))
            instance_destroy(guiParent);
        
        break;
    
    case 23:
        if (alarm[0] == -1)
            instance_destroy(guiParent);
        
        break;
}
