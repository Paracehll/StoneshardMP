instance_to_cut_checked = true;
var _count = array_length(objects_to_cut);
var _object = -4;

for (var i = 0; i < _count; i++)
{
    _object = objects_to_cut[i];
    
    with (instance_position(x + 6, y + 6, _object))
    {
        other.instance_to_cut = id;
        other.cut_sprite = sprite_index;
        other.cut_image_index = image_index;
        var _x = x - sprite_get_xoffset(sprite_index);
        var _y = y - sprite_get_yoffset(sprite_index);
        var _dx = other.x - _x;
        other.cut_draw_x = _x;
        other.cut_draw_y = _y;
        other.cut_h = sprite_get_height(sprite_index);
        other.cut_x = _dx;
        other.cut_w = 26;
    }
    
    if (instance_exists(instance_to_cut))
        break;
}
