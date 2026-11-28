if (instance_exists(o_invisible_skill))
    exit;

with (o_skillmenu)
{
    event_user(0);
    
    if (global.centerCamera)
        scr_camera_set_target(5376, false);
}
