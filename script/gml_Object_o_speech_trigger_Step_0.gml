if (place_meeting(x, y, o_player))
{
    var _dialog_id = dialog_id;
    
    with (o_player)
    {
        scr_dialogue_start(_dialog_id);
        
        if (path != -1)
            next_step = true;
        
        path = -1;
    }
    
    if (instance_exists(camera))
        scr_camera_set_target(camera);
    
    additionalAction();
    instance_destroy();
}
