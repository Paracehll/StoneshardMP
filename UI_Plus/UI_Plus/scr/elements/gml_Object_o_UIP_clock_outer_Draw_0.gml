draw_self()
var _currentHour = ds_map_find_value(global.timeDataMap, "hours")
var _currentMinutes = ds_map_find_value(global.timeDataMap, "minutes")
var _bgWidth = sprite_get_width(bgSprite)
var _bgHeight = sprite_get_height(bgSprite)
var _bgHourWidth = (_bgWidth / 24)
var _nextHour = _currentHour
_nextHour += 12
if (_nextHour >= 24)
    _nextHour -= 24
var _offsetLeft = (_bgHourWidth * (_nextHour + (_currentMinutes / 60)))
draw_sprite_part(bgSprite, 0, _offsetLeft, 0, (_bgWidth - _offsetLeft), _bgHeight, (x + 2), (y + 2))
draw_sprite_part(bgSprite, 0, 0, 0, _offsetLeft, _bgHeight, (((x + 2) + _bgWidth) - _offsetLeft), (y + 2))
