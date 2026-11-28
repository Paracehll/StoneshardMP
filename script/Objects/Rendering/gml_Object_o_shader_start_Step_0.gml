mode_color = scr_timeDayNormalized();
var array_shift = 24;
var circle_part = 8;

if (mode_color == clamp(mode_color, night_start, night_end))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i], var_color[i + 3], (mode_color - night_start) * circle_part);
}

if (mode_color == clamp(mode_color, night_end, sunrise_start))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i + 3], var_color[i + 6], (mode_color - night_end) * circle_part);
}

if (mode_color == clamp(mode_color, sunrise_start, sunrise_end))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i + 6], var_color[i + 9], (mode_color - sunrise_start) * 2);
}

if (mode_color == clamp(mode_color, sunrise_end, day_start))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i + 9], var_color[i + 12], (mode_color - sunrise_end) * circle_part);
}

if (mode_color == clamp(mode_color, day_start, day_end))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i + 12], var_color[i + 15], (mode_color - day_start) * circle_part);
}

if (mode_color == clamp(mode_color, day_end, sunset_start))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i + 15], var_color[i + 18], (mode_color - day_end) * circle_part);
}

if (mode_color == clamp(mode_color, sunset_start, sunset_end))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i + 18], var_color[i + 21], (mode_color - sunset_start) * circle_part);
}

if (mode_color == clamp(mode_color, sunset_end, 1))
{
    for (var i = 0; i < 3; i++)
        var_color[i + array_shift] = lerp(var_color[i + 21], var_color[i], (mode_color - sunset_end) * circle_part);
}

dalph = clamp(max(var_color[24], var_color[25], var_color[26]), 1, 0.55);
dalph = power(dalph, 3);
dalph *= 1.1;
var_color[array_shift] /= 2;
var_color[array_shift + 1] /= 2;
var_color[array_shift + 2] /= 2;
var _dalph = dalph;

with (o_spotlight)
    dalph = _dalph;

var _alpha_max = (mode_color > 0.25 && mode_color < 0.85) ? 0 : 1;
var _alpha = (windows_light_alpha == -1) ? _alpha_max : lerp(windows_light_alpha, _alpha_max, 0.01);

with (c_nightlight)
    image_alpha = _alpha;

windows_light_alpha = _alpha;
