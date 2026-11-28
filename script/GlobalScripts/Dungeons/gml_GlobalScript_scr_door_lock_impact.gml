function scr_door_lock_impact()
{
    scr_audio_play_at(choose(1845, 1846, 1847, 1848), 234);
    ediss = choose(-100, 100);
    drawdir = point_direction(o_player.x, o_player.y, x + 13, y + 13);
    is_visisble_lock = true;
    scr_damage_info(id, ds_list_find_value(global.other_hover, 29), 0);
}
