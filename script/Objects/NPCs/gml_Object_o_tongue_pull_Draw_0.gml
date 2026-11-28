if (instance_exists(target) && instance_exists(owner))
{
    var _xx = x - (5 * owner.image_xscale);
    var _yy = y;
    var _ox = owner.stX - (4 * owner.image_xscale);
    var _oy = (owner.stY - 16) + owner.tongue_yshift;
    var _distance = point_distance(_ox, _oy, _xx, _yy) / 26;
    var _direction = point_direction(_ox, _oy, _xx, _yy);
    var _end = 3;
    draw_sprite_ext(sprite_start, (_distance > 1) ? 6 : _image_index, _ox, _oy, 1, 1, _direction, c_white, 1);
    var i;
    
    for (i = 1; i < (_distance - 1); i++)
        draw_sprite_ext(sprite_mid, _image_index - i, _ox + lengthdir_x(i * 26, _direction), _oy + lengthdir_y(i * 26, _direction), 1, 1, _direction, c_white, 1);
    
    draw_sprite_ext(sprite_end, _image_index, _ox + lengthdir_x(i * 26, _direction), _oy + lengthdir_y(i * 26, _direction), 1, 1, _direction, c_white, 1);
    _image_index += 0.3;
}

with (owner)
{
    if (object_index == o_proselyte_leechlord)
        event_perform(ev_draw, ev_draw_normal);
}
