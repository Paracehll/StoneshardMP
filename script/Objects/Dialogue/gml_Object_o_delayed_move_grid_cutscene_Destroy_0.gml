if (is_method(completion_callback) || (is_numeric(completion_callback) && script_exists(completion_callback)))
{
    if (completion_callback())
        exit;
}

if (is_stop_cutscene)
    scr_cutscene_stop();

with (o_player)
{
    force_move = false;
    scr_stop_player();
}
