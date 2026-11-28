function scr_random_speech(arg0, arg1 = -4, arg2 = 5376, arg3 = false, arg4 = 16777215, arg5 = 0, arg6 = -4, arg7 = -1)
{
    if (global.voice_off)
        return 0;
    
    if (arg0 == "")
        return 0;
    
    if (!instance_exists(arg2))
        return 0;
    else if (arg2 == 5376)
        arg2 = o_player.id;
    
    var _isDisable = false;
    var _force_visible = false;
    
    if (arg7 == -1)
        arg7 = [scr_id_get_name(5376)];
    
    if (object_is_ancestor(arg2.object_index, o_unit))
        _isDisable = scr_instance_exists_in_list(5928, arg2.buffs) || scr_instance_exists_in_list(5918, arg2.buffs) || scr_instance_exists_in_list(5925, arg2.buffs) || !arg2.can_speak;
    else
        _force_visible = true;
    
    if (scr_is_cutscene() || _isDisable)
        return false;
    
    if (!arg3)
    {
        if (instance_exists(o_controller) && !o_controller.show_thinking)
            return false;
        
        if (arg2.visible || _force_visible)
        {
            with (o_unit_text)
            {
                if (instance_number(object_index) <= 2)
                {
                    if (arg2 != owner)
                    {
                        arg3 = true;
                    }
                    else
                    {
                        arg3 = false;
                        break;
                    }
                }
            }
        }
    }
    
    if (!instance_exists(o_unit_text) || arg3)
    {
        with (arg2)
        {
            if (arg1 == -4)
                arg1 = string_to_real(ds_map_find_value(global.speech_chance, arg0));
            
            if (!__is_undefined(arg1))
            {
                if (scr_chance_value(arg1))
                {
                    var first = ds_list_find_index(global.speech_text, arg0);
                    var last = ds_list_find_index(global.speech_text, arg0 + "_end") - 1;
                    
                    if (first >= 0)
                        first++;
                    
                    var value = ds_list_find_value(global.speech_text, irandom_range(first, last));
                    
                    if (__is_undefined(value))
                        value = "no text " + arg0;
                    
                    value = scr_dialog_text_choose_gender(value);
                    value = scr_colorTextStringPlaceholdersReplace(value, arg7);
                    
                    with (scr_voice_text(value, -4, arg4, 0, -39, arg5))
                        force_visible = _force_visible;
                    
                    if (_force_visible || scr_actionsLogVisible())
                        scr_actionsLogSpeech((arg6 == -4) ? id : arg6, arg0, value);
                    
                    return true;
                }
            }
        }
    }
    
    return 0;
}
