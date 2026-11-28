if (is_cutscene)
{
    scr_cutscene_stop();
    
    with (o_player)
        scr_camera_set_target(id);
}

scr_npc_lines_black_tablet_ritual_complete();
