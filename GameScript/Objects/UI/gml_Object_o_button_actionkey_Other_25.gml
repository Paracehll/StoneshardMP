event_inherited();

if (!drawHover)
    exit;

switch (guiInteractiveState)
{
    case 0:
        simpleHoverText = hoverText;
        
        if (macroKey != -4)
            simpleHoverText += (scr_actionsLogGetSpace() + "[" + scr_colorTextStringKeys(macroKey) + "]");
        
        hoverID = scr_hoverCreate(id, id, 9537, hoverPlacementsArray);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
