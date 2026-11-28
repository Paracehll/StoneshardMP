var _speed_mode = false;

if (!instance_exists(o_contract_button))
{
    var _npc = -4;
    
    if (!instance_exists(o_dialogue))
    {
        var _dialog_ids = test_dialog_ids;
        
        if (array_length(_dialog_ids) == 0)
            _dialog_ids = variable_struct_get_names(global.__dialogue_flow_data);
        
        if (!instance_exists(o_NPC))
        {
            with (o_player)
                instance_create_depth(x + 26, y + 26, 0, o_npc_osbr_peasantmale_1);
        }
        
        var _count = array_length(_dialog_ids);
        
        if (_count)
        {
            with (o_NPC)
            {
                if (state != "transition")
                {
                    var _dialog_id = _dialog_ids[irandom(_count - 1)];
                    print("dialogue", _dialog_id);
                    scr_dialogue_check_uncomplete_all(_dialog_id);
                    scr_dialogue_start(_dialog_id);
                    break;
                }
            }
        }
        else
        {
            instance_destroy();
        }
    }
    
    _speed_mode = false;
}
else
{
    var _button_index = irandom(instance_number(o_contract_button) - 1);
    
    with (instance_find(o_contract_button, _button_index))
        event_perform(ev_mouse, ev_left_press);
    
    with (o_reward_container)
        event_user(15);
    
    if (instance_exists(o_dialogue))
        print_e("Contract buttons don't exist while processing dialogue:", scr_dialogue_get_root_name(), ", fragment:", o_dialogue.text_fragment);
    
    _speed_mode = true;
}

if (instance_exists(o_smoothRoomChanger))
{
    with (o_smoothRoomChanger)
    {
        if (alarm[1] > 40)
            alarm[1] = 40;
    }
    
    _speed_mode = false;
}

if (instance_exists(o_globalmap))
{
    with (o_gui_button_map)
        event_user(0);
}

with (o_cutscene_controller)
{
    if (cutscene_on)
    {
        if (++other.test_cutscene_duration >= 500)
        {
            print_w("Cutscene interrupted");
            other.test_cutscene_duration = 0;
            scr_cutscene_stop();
        }
    }
    else
    {
        other.test_cutscene_duration = 0;
    }
}

if (_speed_mode)
{
    if (game_get_speed(gamespeed_fps) < 9999)
    {
        display_reset(display_aa, false);
        game_set_speed(9999, gamespeed_fps);
    }
}
else if (game_get_speed(gamespeed_fps) > 40)
{
    display_reset(display_aa, global.vsync);
    game_set_speed(40, gamespeed_fps);
}
