event_inherited();

switch (guiInteractiveState)
{
    case 2:
        spd = 0;
        track = false;
        break;
    
    case 35:
        if (!select && position_meeting(global.guiMouseX, global.guiMouseY, mask))
        {
            ds_list_copy(excludedObjectsList, global.guiInteractiveExcludedObjectsList);
            
            if (global.inv_select && !checkInventorySelect)
                ds_list_add(excludedObjectsList, 4769);
            
            if (global.skill_select && !checkSkillSelect)
                ds_list_add(excludedObjectsList, 6198, 6423);
            
            if (can_press_gui(id, 4018, global.guiMouseX, global.guiMouseY, excludedObjectsList, checkInventorySelect, checkSkillSelect))
                spd -= (sens * sensModifier);
            
            __dsDebuggerListClear(excludedObjectsList);
        }
        
        break;
    
    case 36:
        if (!select && position_meeting(global.guiMouseX, global.guiMouseY, mask))
        {
            ds_list_copy(excludedObjectsList, global.guiInteractiveExcludedObjectsList);
            
            if (global.inv_select && !checkInventorySelect)
                ds_list_add(excludedObjectsList, 4769);
            
            if (global.skill_select && !checkSkillSelect)
                ds_list_add(excludedObjectsList, 6198, 6423);
            
            if (can_press_gui(id, 4018, global.guiMouseX, global.guiMouseY, excludedObjectsList, checkInventorySelect, checkSkillSelect))
                spd += (sens * sensModifier);
            
            __dsDebuggerListClear(excludedObjectsList);
        }
        
        break;
    
    case 22:
        if (track)
        {
            track = false;
            trackDirection = -4;
        }
        
        break;
}
