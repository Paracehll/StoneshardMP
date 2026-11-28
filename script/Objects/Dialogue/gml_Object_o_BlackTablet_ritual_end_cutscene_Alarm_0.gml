is_cutscene = true;
scr_cutscene_start();

with (o_aeontabula_ritual)
{
    scr_camera_set_target(id);
    sprite_index = s_ritual_aeontabula_end;
    image_speed = 1;
    image_index = 0;
    scr_disable_lt();
}

alarm[1] = 56;
