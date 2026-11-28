global.cameraWidth = 0;
global.cameraHeight = 0;
global.cameraScale = 0;
global.cameraScaleNormalized = 0;
global.gameframe_offset_left = 0;
global.gameframe_offset_top = 0;
global.gameframe_offset_right = 0;
global.gameframe_offset_bottom = 0;
global.gameframe_gui_overlay = -4;

function scr_cameraViewUpdate(arg0)
{
    var _resolutionDataArray = scr_cameraResolutionGet();
    var _width = _resolutionDataArray[0];
    var _height = _resolutionDataArray[1];
    var _scale = _resolutionDataArray[2];
    global.cameraWidth = _width / _scale;
    global.cameraHeight = _height / _scale;
    global.cameraScale = _scale;
    global.cameraScaleNormalized = 1 / _scale;
    
    if (global.gameframe_gui_overlay != -4)
    {
        instance_destroy(global.gameframe_gui_overlay);
        global.gameframe_gui_overlay = -4;
    }
    
    if (os_type == os_windows && arg0 == "windowed")
    {
        global.gameframe_border_width = global.cameraScale;
        global.gameframe_caption_height_normal = ceil((26 + global.gameframe_border_width) / global.cameraScale) * global.cameraScale;
        global.gameframe_caption_height_maximized = global.gameframe_caption_height_normal;
        global.gameframe_offset_left = global.gameframe_border_width / global.cameraScale;
        global.gameframe_offset_top = (global.gameframe_caption_height_normal + global.gameframe_border_width) / global.cameraScale;
        global.gameframe_offset_right = global.gameframe_offset_left;
        global.gameframe_offset_bottom = global.gameframe_offset_right;
        
        with (scr_guiCreateSimple(global.guiBaseContainerVisible, 931, -15500, -global.gameframe_offset_left, -global.gameframe_offset_top))
        {
            global.gameframe_gui_overlay = id;
            guiVisibility = false;
            scr_guiVisibleUpdate(id, guiVisibility);
            sprite_index = s_point;
            image_blend = c_red;
            image_xscale = global.gameframe_offset_left + global.cameraWidth + global.gameframe_offset_right;
            image_yscale = global.gameframe_offset_top;
            scr_guiSizeUpdate(id, image_xscale, image_yscale);
        }
    }
    else
    {
        global.gameframe_border_width = 0;
        global.gameframe_caption_height_normal = 0;
        global.gameframe_caption_height_maximized = global.gameframe_caption_height_normal;
        global.gameframe_offset_left = 0;
        global.gameframe_offset_top = 0;
        global.gameframe_offset_right = 0;
        global.gameframe_offset_bottom = 0;
    }
    
    scr_cameraUpdate(global.cameraX, global.cameraY, true);
    __show_debug_message("[CAMERA] GAMEFRAME OFFSET UPDATED - LEFT: " + string(global.gameframe_offset_left) + " | TOP: " + string(global.gameframe_offset_top) + " | RIGHT: " + string(global.gameframe_offset_right) + " | BOTTOM: " + string(global.gameframe_offset_bottom));
    _width += ((global.gameframe_offset_left + global.gameframe_offset_right) * global.cameraScale);
    _height += ((global.gameframe_offset_top + global.gameframe_offset_bottom) * global.cameraScale);
    surface_resize(application_surface, _width, _height);
    camera_set_view_size(global.cameraMain, _width / _scale, _height / _scale);
    camera_set_view_size(global.cameraGUI, _width / _scale, _height / _scale);
    camera_set_view_size(global.cameraSurface, global.cameraWidth, global.cameraHeight);
    __show_debug_message("[CAMERA] VIEW UPDATED: " + string(_width) + "x" + string(_height) + "x" + string(_scale));
}
