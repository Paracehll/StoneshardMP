scr_stop_player();
scr_cutscene_start();

with (target)
{
    scr_camera_set_target(id);
    scr_npc_change_animation(2989);
    scr_setside(5376);
}

instance_destroy();
