function scr_alarm_get_noise()
{
    var _source = argument[0];
    var _power = argument[1];
    return max(0, (1 + _power) - (1.5 * scr_tile_distance(id, _source)));
}
