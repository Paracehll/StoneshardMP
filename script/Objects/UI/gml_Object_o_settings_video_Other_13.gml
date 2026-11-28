event_inherited();
ini_open("settings.ini");
global.resolution = ini_read_string("video", "resolution", "N/A");
global.display = ini_read_string("video", "display", "N/A");
global.displayMode = ini_read_string("video", "displayMode", "windowed");
global.effectsQuality = ini_read_real("video", "effectsQuality", 2);
global.gameBrightness = math_precision(ini_read_real("video", "gameBrightness", 1), 2);
global.vsync = ini_read_real("video", "vsync", 0);
global.nativeCursor = ini_read_real("video", "nativeCursor", 1);
ini_close();

if (os_type != os_windows)
{
    global.nativeCursor = false;
    
    if (global.displayMode == "borderless")
        global.displayMode = "windowed";
    else if (global.displayMode == "fullscreenBorderless")
        global.displayMode = "fullscreenExclusive";
}
