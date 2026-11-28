instance_destroy(o_BlackTablet_ghoul_grimms_bark_zone);
instance_destroy(o_BlackTablet_ghoul_spawn_area);
instance_destroy(o_BlackTablet_ritual_area);
instance_destroy(o_BlackTablet_ritual_zombie_spawn);

if (scr_npc_lines_black_tablet_is_ritual_complete() || scr_npc_lines_black_tablet_is_ritual_failed())
{
    scr_globaltile_delete("blacktablet_spawn_wave_turn");
    scr_globaltile_delete("blacktablet_spawn_wave");
}
