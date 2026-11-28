var _x = mouse_x div 52;
var _y = mouse_y div 52;
var _filter = scr_globaltile_get("Filter", _x, _y);

if (_filter != -4)
    freePlaceFilter = _filter;
