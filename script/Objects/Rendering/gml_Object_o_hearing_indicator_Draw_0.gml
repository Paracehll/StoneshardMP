var _borderLeft = global.cameraX + sprite_xoffset;
var _borderTop = global.cameraY + sprite_yoffset;
var _borderRight = (_borderLeft + global.cameraWidth) - sprite_width;
var _borderBottom = (_borderTop + global.cameraHeight) - sprite_height;
var _x = clamp(x, _borderLeft, _borderRight);
var _y = clamp(y, _borderTop, _borderBottom);
draw_sprite_ext(sprite_index, image_index, _x, _y, image_xscale, image_yscale, image_angle, image_blend, image_alpha * diss);
var _time = current_time / 300;
var _iterations = 3;
var _amplitude = 1;

for (var i = 0; i < _iterations; i++)
{
    var _xx = _amplitude * cos((i * 2) + _time);
    var _yy = _amplitude * sin((i * 2) + _time);
    draw_sprite_ext(sprite_index, image_index, _x + _xx, _y + _yy, image_xscale, image_yscale, image_angle, image_blend, (image_alpha * diss) / _iterations);
}
