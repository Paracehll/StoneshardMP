var _diss = clamp((image_index - 40) / 11, 0, 100);

with (oCamera)
{
    x += random_range(-_diss, _diss);
    y += random_range(-_diss, _diss);
}
