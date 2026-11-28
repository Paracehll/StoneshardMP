scr_audio_play_at(choose(2028, 2029));
in_focus = !in_focus;

if (in_focus)
{
    sprite_index = s_boulder_throw_start;
    scr_set_lt();
    image_index = 0;
    image_speed = 1;
    ds_grid_set(o_controller.posgrid, x div 26, y div 26, -4);
}
else
{
    image_speed = -1;
    ds_grid_set(o_controller.posgrid, x div 26, y div 26, id);
}
