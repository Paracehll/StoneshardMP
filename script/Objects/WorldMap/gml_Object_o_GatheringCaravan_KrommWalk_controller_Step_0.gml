with (target)
{
    if (scr_tile_distance(id, 5376) > 3)
    {
        step = 1;
        scr_turn_npc(o_player.x, o_player.y);
    }
    else
    {
        instance_destroy(other);
        scr_cutscene_stop();
    }
}
