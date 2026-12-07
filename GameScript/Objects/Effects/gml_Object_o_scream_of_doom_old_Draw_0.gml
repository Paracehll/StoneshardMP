if (instance_exists(target) && instance_exists(owner))
{
    var _distance = point_distance(owner.x, owner.y, x, y) / 26;
    var _direction = point_direction(owner.x, owner.y, target.x, target.y);
    var _end = 3;
    image_index = 13 + (6 * sin(current_time / 300));
    draw_sprite_ext(s_screamofdoom_mid, image_index, x, y, 1, 1, _direction, c_white, 1);
    var _final = min(_end, _distance);
    
    for (var i = 1; i < _final; i++)
    {
        var _sprite = 1774;
        
        if (i == 1)
            _sprite = 1773;
        else if ((i == _final) - 1)
            _sprite = 1776;
        
        draw_sprite_ext(_sprite, image_index - i, x - lengthdir_x(i * 26, _direction), y - lengthdir_y(i * 26, _direction) - 3, 1, 1, _direction, c_white, 1);
    }
}
