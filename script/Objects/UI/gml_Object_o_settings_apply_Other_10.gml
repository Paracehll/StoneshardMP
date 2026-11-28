with (global.settingsMenuTab)
    event_user(2);

if (global.settingsMenuRecreate)
{
    with (guiParent)
        event_user(15);
}

if (!variable_global_exists("speedisother"))
    global.speedisother = 0;

if (global.speedToggle == 1)
    scr_actionsLogUpdate("Game speed: " + string((global.speedisother == 0) ? global.speedslider : global.speedother));

game_set_speed((global.speedisother == 1 && global.speedToggle == 1) ? (global.speedother * 40) : (global.speedslider * 40), gamespeed_fps);

if (global.speedToggle == 0)
    global.speedisother = 0;
