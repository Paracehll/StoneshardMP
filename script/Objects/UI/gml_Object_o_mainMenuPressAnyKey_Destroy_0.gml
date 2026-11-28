scr_guiCreateContainer(global.guiBaseContainerVisible, 4715);

if (!instance_exists(o_mouseLockController))
    instance_create_depth(-50, -50, 0, o_mouseLockController);
