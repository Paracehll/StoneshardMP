global.display_number = -1;
global.display_x = -100000;
global.display_y = -100000;
global.display_width = -100000;
global.display_height = -100000;

function scr_cameraDisplayDataUpdate()
{
    var _displayData = scr_cameraDisplayDataFromString(global.display);
    
    if (!scr_cameraDisplayExists(_displayData))
    {
        _displayData = array_get(scr_cameraDisplaysData(), 0);
        global.display = scr_cameraDisplayDataToString(_displayData);
        __show_debug_message("[CAMERA - DISPLAY] DOESN'T EXIST, NEW: " + string(global.display));
    }
    
    global.display_number = _displayData[0];
    global.display_x = _displayData[1];
    global.display_y = _displayData[2];
    global.display_width = _displayData[3];
    global.display_height = _displayData[4];
    __show_debug_message("[CAMERA - DISPLAY] DATA UPDATED: " + string(global.display));
}
