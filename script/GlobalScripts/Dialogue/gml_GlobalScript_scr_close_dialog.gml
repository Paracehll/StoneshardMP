function scr_close_dialog()
{
    with (o_dialogue)
    {
        dialogue_ended = true;
        instance_destroy();
    }
}
