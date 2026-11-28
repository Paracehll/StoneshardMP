if (instance_exists(o_npc_priest_RC) && instance_exists(o_player))
{
    if (!scr_is_cutscene() && (!is_visible(o_npc_priest_RC.id) || scr_tile_distance(3274, 5376) > 6))
        alarm[0] = 40;
}
else
{
    instance_destroy();
}
