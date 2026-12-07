if (duration != -4)
{
    duration--;
    
    if (duration <= 0)
    {
        is_execute = true;
        instance_destroy();
    }
}

with (o_player)
{
    if (scr_tile_distance(id, other.id) == 1)
        scr_restore_mp(id, -0.05 * max_mp, scr_actionsLogGetName(other.id));
}
