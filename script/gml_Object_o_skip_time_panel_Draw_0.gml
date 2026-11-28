event_inherited();
var _currentHour = ds_map_find_value(global.timeDataMap, "hours");
var _bgWidth = sprite_get_width(bgSprite);
var _bgHeight = sprite_get_height(bgSprite);
var _bgHourWidth = _bgWidth / 24;
var _nextHour = _currentHour;

if (_nextHour >= 24)
    _nextHour = 0;

if (!_nextHour)
{
    draw_sprite(bgSprite, 0, x + contentAreaX, y + contentAreaY);
}
else
{
    var _offsetLeft = _bgHourWidth * _nextHour;
    draw_sprite_part(bgSprite, 0, _offsetLeft, 0, _bgWidth - _offsetLeft, _bgHeight, x + contentAreaX, y + contentAreaY);
    draw_sprite_part(bgSprite, 0, 0, 0, _offsetLeft, _bgHeight, (x + contentAreaX + _bgWidth) - _offsetLeft, y + contentAreaY);
}
