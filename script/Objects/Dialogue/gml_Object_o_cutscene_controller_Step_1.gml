if (cutscene_on)
{
    if (checkTimeskipCutsceneFinish)
    {
        if (!instance_exists(o_smoothRoomChanger) && !instance_exists(o_sleepController))
        {
            checkTimeskipCutsceneFinish = false;
            scr_cutscene_stop(10);
        }
    }
    
    if (cameraFocus)
        scr_camera_set_target(id, false);
    
    var dialog_array;
    dialog_array[5] = 5376;
    var dialog = 0;
    
    with (o_dialog_controller)
    {
        dialog_array = ds_list_find_value(dialog_list, dialog_number);
        dialog = is_dialog;
    }
    
    with (o_player)
    {
        if (dialog)
        {
            if (dialog_array[5] == 5376)
            {
            }
            else
            {
                scr_camera_set_target(dialog_array[5], true, dialog_array[3], dialog_array[4]);
            }
        }
    }
    
    with (o_floor_target)
        can_move = false;
}
