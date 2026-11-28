if (instance_exists(target) && instance_exists(owner))
{
    var _yshift = 10;
    var _distance = point_distance(owner.x, owner.y - _yshift, target.x, target.y) / 26;
    var _direction = point_direction(owner.x, owner.y - _yshift, target.x, target.y);
    draw_sprite_ext(s_meltingray_start, image_index, owner.x, owner.y - _yshift, 1, 1, _direction, c_white, 1);
    var i;
    
    for (i = 1; i < _distance; i++)
        draw_sprite_ext(s_meltingray_mid, image_index, owner.x + lengthdir_x(i * 26, _direction), (owner.y - _yshift) + lengthdir_y(i * 26, _direction), 1, 1, _direction, c_white, 1);
    
    draw_sprite_ext(s_meltingray_end, image_index, owner.x + lengthdir_x((i - 1) * 26, _direction), (owner.y - _yshift) + lengthdir_y((i - 1) * 26, _direction), 1, 1, _direction, c_white, 1);
}
