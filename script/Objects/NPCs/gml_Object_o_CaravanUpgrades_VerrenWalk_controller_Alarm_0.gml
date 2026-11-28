alarm[0] = delay;
scr_camera_set_target(5376);
turn_count++;

if (!self.__step(7072))
{
    instance_destroy();
    scr_cutscene_stop();
    
    if (is_string(dialog_id))
    {
        var _dialog_id = dialog_id;
        
        with (o_verren_brynn)
        {
            if (state == "work" && scr_tile_distance(id, target) > 0)
                state = "move_to_work";
            
            scr_dialogue_start(_dialog_id);
            scr_setside(5376);
        }
    }
}
