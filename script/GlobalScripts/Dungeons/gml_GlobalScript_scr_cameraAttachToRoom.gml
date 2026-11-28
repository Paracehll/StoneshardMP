function scr_cameraAttachToRoom()
{
    view_enabled = true;
    view_visible[0] = true;
    view_camera[0] = global.cameraMain;
    __show_debug_message("[CAMERA] ATTACHED TO ROOM - " + room_get_name(room));
}
