if (!(ds_map_find_value(data, "is_fire") == true))
    exit;

var _depth = 0;
var _x = 0;
var _y = 0;
var _scale_x = 1;
var _scale_y = 1;
var _angle = 0;

if (instance_exists(throw_id))
{
    with (throw_id)
    {
        _depth = depth;
        _x = x;
        _y = draw_y;
        _scale_x = image_xscale;
        _scale_y = image_yscale;
        _angle = angle;
    }
}
else
{
    _depth = depth;
    _x = x;
    _y = y;
    _scale_x = image_xscale;
    _scale_y = image_yscale;
    _angle = image_angle;
}

var _effects_data_array_length = array_length(effects_data_array);

for (var _i = 0; _i < _effects_data_array_length; _i += 6)
{
    var _effect_id = effects_data_array[_i + 1];
    var _effect_rotate_offset_x = effects_data_array[_i + 2];
    var _effect_rotate_offset_y = effects_data_array[_i + 3];
    var _effect_offset_x = effects_data_array[_i + 4];
    var _effect_offset_y = effects_data_array[_i + 5];
    var _effect_rotate_x = rotate_x(_x, _effect_rotate_offset_x, _effect_rotate_offset_y, _scale_x, _scale_y, _angle);
    var _effect_rotate_y = rotate_y(_y, _effect_rotate_offset_x, _effect_rotate_offset_y, _scale_x, _scale_y, _angle);
    
    with (_effect_id)
    {
        depth = _depth - 1;
        x = _effect_rotate_x + (_effect_offset_x * _scale_x);
        y = _effect_rotate_y + (_effect_offset_y * _scale_y);
        image_xscale = _scale_x;
        image_yscale = _scale_y;
    }
}

var _lights_data_array_length = array_length(lights_data_array);

for (var _i = 0; _i < _lights_data_array_length; _i += 6)
{
    var _light_id = lights_data_array[_i + 1];
    var _light_rotate_offset_x = lights_data_array[_i + 2];
    var _light_rotate_offset_y = lights_data_array[_i + 3];
    var _light_offset_x = lights_data_array[_i + 4];
    var _light_offset_y = lights_data_array[_i + 5];
    var _light_rotate_x = rotate_x(_x, _light_rotate_offset_x, _light_rotate_offset_y, _scale_x, _scale_y, _angle);
    var _light_rotate_y = rotate_y(_y, _light_rotate_offset_x, _light_rotate_offset_y, _scale_x, _scale_y, _angle);
    
    with (_light_id)
    {
        x = _light_rotate_x + (_light_offset_x * _scale_x);
        y = _light_rotate_y + (_light_offset_y * _scale_y);
        image_xscale = abs(image_xscale) * _scale_x;
        image_yscale = abs(image_xscale) * _scale_y;
    }
}
