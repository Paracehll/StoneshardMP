function scr_mainMenuInit()
{
    instance_create_depth(-50, -50, -6000, o_menuTransition);
    instance_create_depth(-50, -50, -5000, o_mainMenuPressAnyKey);
    instance_create_depth(-50, -50, 0, o_mainmenusound);
}
