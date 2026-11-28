function scr_exit_dialog()
{
    with (o_dialogue)
    {
        is_activate = false;
        dialogue_ended = true;
        event_perform(ev_step, ev_step_normal);
        instance_destroy();
    }
}
