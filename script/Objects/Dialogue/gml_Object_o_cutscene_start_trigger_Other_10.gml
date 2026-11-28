if (!alarm[1])
{
    if (!is_execute)
    {
        print("Cutscene trigger event 0");
        
        if (sound != -4)
            audio_play_sound(sound, 2, 0);
        
        if (on_cutscene_start != -4)
            on_cutscene_start();
        
        with (o_cutscene_controller)
        {
            event_user(0);
            scr_stop_player(1);
            
            if (other.state != -4)
            {
                cutscenre_player_pathstart(other.state);
                
                if (other.is_need_teleport)
                    instance_create_depth(cutscene_player_position[other.state][0], cutscene_player_position[other.state][1], 0, o_cutscene_teleporter);
            }
            else if (needStartPosition)
            {
                with (o_player)
                    scr_turn(x, y);
            }
            else
            {
                cutscenre_player_pathstart(0);
            }
        }
        
        alarm[0] = script_time_delay;
        
        if (camera_x != -4 && camera_y != -4)
            instance_create_depth(camera_x, camera_y, 0, o_camera);
        
        is_execute = true;
    }
}
