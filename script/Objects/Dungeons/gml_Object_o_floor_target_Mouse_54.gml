if (scr_is_cutscene())
    exit;

if (instance_exists(o_open_book))
    exit;

if (!instance_exists(o_floor_target))
    exit;

if (!is_allow_actions())
    exit;

if (instance_is(i_id, 3804))
    exit;

if (can_move && !alarm[2])
{
    event_user(2);
    
    with (o_player)
    {
        if (path)
            scr_stop_player();
    }
    
    target_id = i_id;
}
