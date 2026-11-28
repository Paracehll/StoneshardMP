switch (guiInteractiveState)
{
    case 0:
        image_alpha = 0.025;
        hoverID = scr_hoverCreate(id, id, 3382, [1, 2, 0, 8]);
        break;
    
    case 1:
        image_alpha = 0;
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
