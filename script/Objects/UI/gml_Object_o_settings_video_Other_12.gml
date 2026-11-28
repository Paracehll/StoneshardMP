event_inherited();
var _resolutionPrevious = global.resolution;

with (o_slider)
    event_user(0);

with (o_checkbox)
    event_user(1);

with (o_combobox)
    event_user(1);

ini_open("settings.ini");
ini_write_string("video", "resolution", global.resolution);
ini_write_string("video", "display", global.display);
ini_write_string("video", "displayMode", global.displayMode);
ini_write_real("video", "effectsQuality", global.effectsQuality);
ini_write_real("video", "gameBrightness", global.gameBrightness);
ini_write_real("video", "vsync", global.vsync);
ini_write_real("video", "nativeCursor", global.nativeCursor);
ini_close();
scr_cameraReset();

if (room == global.mainMenuRoom && global.resolution != _resolutionPrevious)
{
    with (o_mainMenuNavContainer)
        event_user(15);
    
    with (o_mainMenuSmoke)
        event_user(0);
    
    global.settingsMenuRecreate = true;
}
