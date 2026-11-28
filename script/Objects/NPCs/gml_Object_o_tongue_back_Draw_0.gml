if (instance_exists(target))
{
    var _xx = x;
    var _yy = y - 10;
    var _ox = target.stX - (4 * target.image_xscale);
    var _oy = (target.stY - 16) + target.tongue_yshift;
    var _distance = point_distance(_ox, _oy, _xx, _yy) / 26;
    var _direction = point_direction(_ox, _oy, _xx, _yy);
    draw_sprite_ext(sprite_start, (_distance > 1) ? 6 : _image_index, _ox, _oy, 1, 1, _direction, c_white, 1);
    
    if (!is_execute)
    {
        var i;
        
        for (i = 1; i < (_distance - 1); i++)
            draw_sprite_ext(sprite_mid, _image_index - i, _ox + lengthdir_x(i * 26, _direction), _oy + lengthdir_y(i * 26, _direction), 1, 1, _direction, c_white, 1);
        
        draw_sprite_ext(sprite_end, _image_index, _ox + lengthdir_x(i * 26, _direction), _oy + lengthdir_y(i * 26, _direction), 1, 1, _direction, c_white, 1);
        _image_index += 0.3;
    }
    else
    {
        _image_index -= 0.3;
    }
}

with (target)
{
    if (object_index == o_proselyte_leechlord)
        event_perform(ev_draw, ev_draw_normal);
}
