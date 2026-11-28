if (!is_activate)
{
    alarm[1] = 1;
    exit;
}

scr_dialogue_flow_play_voiceover();

if (scr_dialogue_fragment_spec_check(text_fragment, "set_camera"))
{
    debug_print("Call camera control", text_fragment);
    scr_dialogue_control_camera(text_fragment);
}

with (o_unit_state_indicator_dialog)
    instance_destroy();

if (instance_exists(speaker_instance))
    scr_stateIndicatorCreate(7726, speaker_instance);
