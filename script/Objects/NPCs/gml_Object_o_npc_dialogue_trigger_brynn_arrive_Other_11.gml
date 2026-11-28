if (scr_dialogue_complete("arrivalBrynn01"))
{
    instance_destroy();
    exit;
}

if (instance_exists(o_player))
{
    owner = instance_nearest(o_player.x, o_player.y, o_npc_guard_brynn);
    event_inherited();
}
