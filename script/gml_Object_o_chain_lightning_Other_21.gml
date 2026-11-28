if (instance_exists(target) && instance_exists(owner))
{
    var _xx = x;
    var _yy = y - 5;
    var _ox = target_x;
    var _oy = target_y;
    var _distance = point_distance(_ox, _oy, _xx, _yy) / 26;
    var _direction = point_direction(_ox, _oy, _xx, _yy);
    var _lightSurfaceOffset = o_shader_start.lightSurfaceOffset;
    var _end = 3;
    var i;
    
    for (i = 0; i < (_distance - 1); i++)
        draw_sprite_ext(sprite_mid, _image_index - i, ((_ox + lengthdir_x(i * 26, _direction)) - global.cameraX) + _lightSurfaceOffset, ((_oy + lengthdir_y(i * 26, _direction)) - global.cameraY) + _lightSurfaceOffset, 1, 1, _direction, c_white, 1);
    
    draw_sprite_ext(sprite_end, _image_index, ((_ox + lengthdir_x(i * 26, _direction)) - global.cameraX) + _lightSurfaceOffset, ((_oy + lengthdir_y(i * 26, _direction)) - global.cameraY) + _lightSurfaceOffset, 1, 1, _direction, c_white, 1);
    _image_index += 0.35;
}
