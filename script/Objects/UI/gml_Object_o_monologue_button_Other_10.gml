with (o_monologue)
{
    with (o_floor_target)
        can_move = true;
    
    is_dialog = false;
    
    with (o_cutscene_controller)
        cutscene_on = false;
    
    audio_stop_sound(snd);
    
    if (script != -4)
        script_execute(script);
    
    instance_destroy();
}

instance_destroy();
