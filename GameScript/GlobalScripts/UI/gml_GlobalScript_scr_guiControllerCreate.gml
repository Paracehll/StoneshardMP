global.guiInitVarsArray = -4;
global.guiController = -4;
global.guiMouseX = -5000;
global.guiMouseY = -5000;
global.guiMousePreviousX = -5000;
global.guiMousePreviousY = -5000;
global.guiMouseDeltaX = 0;
global.guiMouseDeltaY = 0;
global.guiInteractiveExcludedObjectsList = -4;

function scr_guiControllerCreate()
{
    global.guiInteractiveExcludedObjectsList = __dsDebuggerListCreate();
    ds_list_add(global.guiInteractiveExcludedObjectsList, 2349);
    global.guiController = instance_create_depth(-50, -50, 0, o_guiController);
}
