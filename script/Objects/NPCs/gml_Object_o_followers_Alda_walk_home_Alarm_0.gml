alarm[0] = 5;

with (target)
{
    if (other.force || scr_tile_distance(id, target_array[0]) == 0)
    {
        scr_invis_enable_npc(true, true);
        scr_npc_set_global_info("current_floor", "H1");
        instance_destroy(other.id);
        scr_cutscene_stop();
        exit;
    }
    
    scr_turn_npc(target_array[0].x, target_array[0].y);
}
