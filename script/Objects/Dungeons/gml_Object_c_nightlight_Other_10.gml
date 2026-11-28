var _light = light;
_light.light_is_active = true;

with (o_player)
{
    if (other.y > y)
        _light.light_is_active = false;
}
