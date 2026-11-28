event_inherited();
ini_open("settings.ini");
ini_section_delete("video");
ini_close();

if (room == global.mainMenuRoom)
{
    global.resolution = "N/A";
    global.settingsMenuRecreate = true;
}

global.display = "N/A";
global.displayMode = "windowed";
scr_cameraReset();
ini_open("settings.ini");
ini_write_string("video", "resolution", global.resolution);
ini_write_string("video", "display", global.display);
ini_write_string("video", "displayMode", global.displayMode);
ini_close();

with (o_mainMenuNavContainer)
    event_user(15);

event_user(3);
