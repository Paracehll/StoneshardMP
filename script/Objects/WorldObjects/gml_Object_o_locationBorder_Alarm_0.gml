culling = 1;
var _border = collision_point(x, y, o_locationBorderMountins, 0, 1);

if (_border)
    instance_destroy();
