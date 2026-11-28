var len = point_distance(x, y, xprevious, yprevious);
var dir = point_direction(x, y, xprevious, yprevious);

for (i = 0; i <= len; i += 2)
{
    var col = 126 + random(125);
    part_type_colour1(global.whitepart_stat, make_colour_rgb(col, col, col));
    part_particles_create(global.main_part, x + lengthdir_x(i, dir), y + lengthdir_y(i, dir), global.whitepart_stat, 1);
}

if (y > ystart)
    instance_destroy();
