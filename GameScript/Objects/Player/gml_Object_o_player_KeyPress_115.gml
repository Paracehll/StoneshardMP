if (global.speedToggle == 1)
{
    global.speedisother = !global.speedisother;
    scr_actionsLogUpdate("Game speed: " + string((global.speedisother == 0) ? global.speedslider : global.speedother));
}

game_set_speed((global.speedisother == 1 && global.speedToggle == 1) ? (global.speedother * 40) : (global.speedslider * 40), gamespeed_fps);

if (global.speedToggle == 0)
    global.speedisother = 0;
