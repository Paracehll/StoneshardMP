global.window_x = -100000;
global.window_y = -100000;
global.window_width = -100000;
global.window_height = -100000;
global.window_offset_x = 0;
global.window_offset_y = 0;
global.window_ratio = 1;

function scr_cameraWindowDataUpdate(arg0)
{
    var _resolutionData = scr_cameraResolutionGet();
    var _resolutionWidth = _resolutionData[0];
    var _resolutionHeight = _resolutionData[1];
    var _resolutionScale = _resolutionData[2];
    
    if (arg0 == "windowed" || arg0 == "borderless")
    {
        global.window_width = _resolutionWidth + ((global.gameframe_offset_left + global.gameframe_offset_right) * _resolutionScale);
        global.window_height = _resolutionHeight + ((global.gameframe_offset_top + global.gameframe_offset_bottom) * _resolutionScale);
        global.window_x = global.display_x + (ceil(global.display_width - global.window_width) / 2);
        global.window_y = global.display_y + (ceil(global.display_height - global.window_height) / 2);
        global.window_ratio = 1;
        global.window_offset_x = 0;
        global.window_offset_y = 0;
    }
    else
    {
        global.window_width = global.display_width;
        global.window_height = global.display_height;
        global.window_x = global.display_x;
        global.window_y = global.display_y;
        global.window_ratio = min(global.window_width / _resolutionWidth, global.window_height / _resolutionHeight);
        global.window_offset_x = floor((global.window_width - (_resolutionWidth * global.window_ratio)) / 2);
        global.window_offset_y = floor((global.window_height - (_resolutionHeight * global.window_ratio)) / 2);
    }
    
    __show_debug_message("[CAMERA - WINDOW] DATA UPDATED: " + string(global.window_x) + ", " + string(global.window_y) + " | " + string(global.window_width) + "x" + string(global.window_height) + " | " + string(global.window_offset_x) + ", " + string(global.window_offset_y) + " | " + string(global.window_ratio));
}
