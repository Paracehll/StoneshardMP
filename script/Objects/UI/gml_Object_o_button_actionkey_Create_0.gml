event_inherited();
drawText = false;
macroKey = -4;
actionKeyPressed = false;
actionKeyNoCheck = false;
drawHover = true;
hoverText = "N/A";
simpleHoverText = "N/A";
simpleHoverColor = make_colour_rgb(149, 121, 106);
hoverID = -4;
hoverPlacementsArray = [2, 1, 0, 0];
checkVisible = true;
checkClickMask = true;
checkCutscene = true;
checkCanPress = true;
checkInventorySelect = true;
checkSkillSelect = true;
excludedObjectsList = __dsDebuggerListCreate();

checkActive = function(arg0 = global.guiMouseX, arg1 = global.guiMouseY)
{
    __dsDebuggerListClear(excludedObjectsList);
    ds_list_copy(excludedObjectsList, global.guiInteractiveExcludedObjectsList);
    
    if (global.inv_select && !checkInventorySelect)
        ds_list_add(excludedObjectsList, 4769);
    
    if (global.skill_select && !checkSkillSelect)
        ds_list_add(excludedObjectsList, 6198, 6423);
    
    return !alarm[1] && is_activate && (!checkVisible || visible) && (!checkClickMask || !instance_exists(clickMask) || position_meeting(arg0, arg1, clickMask)) && (!checkCutscene || !scr_is_cutscene()) && (!checkCanPress || can_press_gui(id, 4018, arg0, arg1, excludedObjectsList, checkInventorySelect, checkSkillSelect));
};
