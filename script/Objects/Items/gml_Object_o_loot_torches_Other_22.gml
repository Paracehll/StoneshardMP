var _effects_data_array_length = array_length(effects_data_array);

for (var _i = 0; _i < _effects_data_array_length; _i += 6)
    effects_data_array[_i + 1] = instance_create_depth(-50, -50, depth - 1, effects_data_array[_i]);

var _lights_data_array_length = array_length(lights_data_array);
var _lights_depth_offset = -((_effects_data_array_length > 0) + 1);

for (var _i = 0; _i < _lights_data_array_length; _i += 6)
{
    lights_data_array[_i + 1] = scr_light_constructor(-50, -50, depth, lights_data_array[_i]);
    lights_data_array[_i + 1].owner = id;
    lights_data_array[_i + 1].depth_offset = _lights_depth_offset;
    lights_data_array[_i + 1].light_parent_instance = id;
    lights_data_array[_i + 1].light_radius = light_radius;
    
    if (_i != 0)
        lights_data_array[_i + 1].is_light_to_remove_from_array = true;
    
    if (light_blend_color != -1)
        lights_data_array[_i + 1].blend = light_blend_color;
}
