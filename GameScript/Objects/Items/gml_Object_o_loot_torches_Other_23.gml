var _effects_data_array_length = array_length(effects_data_array);

for (var _i = 0; _i < _effects_data_array_length; _i += 6)
{
    instance_destroy(effects_data_array[_i + 1]);
    effects_data_array[_i + 1] = -4;
}

var _lights_data_array_length = array_length(lights_data_array);

for (var _i = 0; _i < _lights_data_array_length; _i += 6)
{
    instance_destroy(lights_data_array[_i + 1]);
    lights_data_array[_i + 1] = -4;
}
