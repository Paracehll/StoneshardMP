var _x = x div 26;
var _y = (y div 26) - 1;
wallgrid_add(_x, _y, 5);
instance_create_depth(_x * 26, _y * 26, depth, o_light_wall);
scr_barrier_fill_cells(0, -1);
