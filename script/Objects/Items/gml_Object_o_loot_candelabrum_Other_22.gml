event_inherited();

if (image_index == 0)
{
    effects_data_array[2] = -5;
    effects_data_array[3] = -8;
    effects_data_array[8] = -1;
    effects_data_array[9] = -10;
    effects_data_array[14] = 3;
    effects_data_array[15] = -8;
    lights_data_array[2] = -5;
    lights_data_array[3] = -8;
    lights_data_array[8] = -1;
    lights_data_array[9] = -10;
    lights_data_array[14] = 3;
    lights_data_array[15] = -8;
}
else
{
    effects_data_array[2] = 7;
    effects_data_array[3] = 1;
    effects_data_array[8] = 7;
    effects_data_array[9] = 5;
    effects_data_array[14] = 3;
    effects_data_array[15] = 8;
    lights_data_array[2] = 7;
    lights_data_array[3] = 1;
    lights_data_array[8] = 7;
    lights_data_array[9] = 5;
    lights_data_array[14] = 3;
    lights_data_array[15] = 8;
}

var _lights_data_array_length = array_length(lights_data_array);

for (var _i = 0; _i < _lights_data_array_length; _i += 6)
{
    with (lights_data_array[_i + 1])
        alpha /= 2;
}
