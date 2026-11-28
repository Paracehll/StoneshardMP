function scr_speech_text()
{
    with (scr_dialog_create(id, true))
    {
        var _function = "Prologue_Next";
        text_array = argument[0];
        
        if (instance_exists(o_player))
        {
            name = o_player.name;
            avatar = o_player.avatar;
        }
        
        if (is_array(text_array))
            text = text_array[0];
        else
            text = text_array;
        
        if (argument_count > 2)
            script = argument[2];
        
        if (argument_count > 3)
            _function = argument[3];
        
        if (argument_count > 4)
            avatar = argument[4];
        
        if (argument_count > 5)
            name = argument[5];
        
        if (argument_count > 1)
        {
            dialog_voice = argument[1];
            var _sound;
            
            if (is_array(dialog_voice))
                _sound = dialog_voice[0];
            else
                _sound = dialog_voice;
            
            var _voice_snd = __asset_get_index(_sound);
            
            if (!__is_undefined(_voice_snd))
                snd = audio_play_sound(_voice_snd, 1, 0);
        }
        
        scr_create_contract_button(scr_player_answer("continue"), _function);
        
        with (render)
            event_user(0);
        
        return id;
    }
    
    return -4;
}
