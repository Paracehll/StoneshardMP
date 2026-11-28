event_inherited();
scr_dust_emition(22, 5, drawdir, 10, x, y);
scr_dust_emition(12, 4, drawdir, 20, x, y);
scr_audio_play_at(choose(1553, 1554, 1555, 1556, 1557), 234);
scr_audio_play_at(choose(1562, 1563, 1564, 1565), 234);
scr_collision_clear(o_controller.newgrid, x div 26, y div 26);

repeat (4 + random(4))
{
    with (instance_create_depth(x + 13, y + 13, 0, o_boards))
    {
        direction = other.drawdir + random_range(-5, 5);
        speed = 5 + random(20);
    }
}

scr_blood_emit_ext(10 + random(15), 8 + random(20), drawdir - 45, 55, x + 13, y + 13);
instance_create_depth(xx, yy, 0, o_broke);

with (o_player)
    event_user(5);

scr_door_grids_open();

with (o_fogrender)
    event_user(2);
