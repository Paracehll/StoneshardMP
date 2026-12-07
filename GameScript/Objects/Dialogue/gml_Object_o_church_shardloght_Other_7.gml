instance_destroy(o_camera);
instance_destroy(o_screenshake);
scr_cutscene_reset_camera();
instance_destroy();

with (o_church_cage)
    alarm[0] = 30;

with (o_brokencage)
{
    x += 13;
    y += 13;
}
