if (can_work)
{
    var _x = irandom_range(x - 8, x + 8);
    var _y = irandom_range(y - 8, y + 8);
    part_particles_create(global.campsmoke, _x, _y, global.pt_CampfireSmoke, 1);
}
