with (o_dialog_controller)
{
    if (dialog_voice != -4)
        audio_stop_sound(dialog_voice);
    
    if (is_dialog)
    {
        if (dialog_number < (ds_list_size(dialog_list) - 1))
        {
            dialog_number++;
            dialog_array = ds_list_find_value(dialog_list, dialog_number);
            dialog_voice = audio_play_sound(dialog_array[6], 1, 0);
            string_counter = 0;
            
            if (ds_map_exists(dialog_actions_map, dialog_number))
                script_execute(ds_map_find_value(dialog_actions_map, dialog_number));
            
            if (dialog_number == (ds_list_size(dialog_list) - 1))
            {
                with (other.id)
                    text = ds_list_find_value(global.prologue_text, 25);
            }
            
            with (o_dialogue)
            {
                text = other.dialog_array[2];
                owner = other.dialog_array[5];
                avatar = other.dialog_array[0];
                name = other.dialog_array[1];
                string_counter = 0;
                
                with (render)
                    event_user(0);
            }
        }
        else
        {
            alarm[0] = 1;
            
            with (other.id)
                instance_destroy();
        }
    }
}
