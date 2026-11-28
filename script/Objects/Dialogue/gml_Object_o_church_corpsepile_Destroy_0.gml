event_inherited();

with (instance_create_depth(x, y, depth, o_church_corpsepile_dead))
{
    image_speed = 1;
    sprite_index = other.sprite_index;
    scr_set_lt();
}

scr_notify("Delete_Stuff");
scr_audio_play_at(2286);
scr_light_grid_set(x div 26, y div 26, 8);
scr_psy_change("SanitySituational", -3, "church_corpsepile");
