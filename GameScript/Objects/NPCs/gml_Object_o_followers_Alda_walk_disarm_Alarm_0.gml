with (target)
{
    if (scr_tile_distance(id, 5376) > 1)
    {
        step = 1;
        scr_turn_npc(o_player.x, o_player.y);
    }
    else if (other.is_disarm)
    {
        scr_npc_change_animation(205, 1, 1, 86);
        scr_setside(5376);
    }
    else
    {
        scr_npc_change_animation(918);
        scr_setside(5376, true);
        instance_destroy(other.id);
        scr_cutscene_stop();
    }
}

alarm[0] = 5;
