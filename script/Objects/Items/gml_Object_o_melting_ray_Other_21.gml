if (instance_exists(target) && instance_exists(owner))
{
    var _yshift = 10;
    var _distance = point_distance(owner.x, owner.y - _yshift, target.x, target.y) / 26;
    var _direction = point_direction(owner.x, owner.y - _yshift, target.x, target.y);
    var _lightSurfaceOffset = o_shader_start.lightSurfaceOffset;
    
    for (var i = 1; i < _distance; i++)
        draw_sprite_ext(s_meltingray_mid, image_index, ((owner.x + lengthdir_x(i * 26, _direction)) - global.cameraX) + _lightSurfaceOffset, (((owner.y - _yshift) + lengthdir_y(i * 26, _direction)) - global.cameraY) + _lightSurfaceOffset, 1, 1, _direction, c_white, 1);
}
