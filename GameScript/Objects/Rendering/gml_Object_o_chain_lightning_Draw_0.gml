if (instance_exists(target) && instance_exists(owner))
{
    var _ox = target_x;
    var _oy = target_y - 5;
    var _xx = x;
    var _yy = y;
    var _distance = point_distance(_ox, _oy, _xx, _yy) / 26;
    var _direction = point_direction(_ox, _oy, _xx, _yy);
    var _end = 3;
    var i;
    
    for (i = 0; i < (_distance - 1); i++)
        draw_sprite_ext(sprite_mid, _image_index - i, _ox + lengthdir_x(i * 26, _direction), _oy + lengthdir_y(i * 26, _direction), 1, 1, _direction, c_white, 1);
    
    draw_sprite_ext(sprite_end, _image_index, _ox + lengthdir_x(i * 26, _direction), _oy + lengthdir_y(i * 26, _direction), 1, 1, _direction, c_white, 1);
    _image_index += 0.35;
}
