with (o_player)
{
    var xp = x - 2;
    var yp = y - 13;
    part_system_depth(global.main_part, depth - 1);
    part_particles_create(global.main_part, xp, yp, global.pt_steam, 6);
}

alarm[0] = 52;
