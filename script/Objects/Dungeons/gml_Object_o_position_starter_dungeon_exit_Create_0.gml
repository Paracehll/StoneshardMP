event_inherited();
position_tag = "dungeonExit";
var _globalX = x div 26;
var _globalY = y div 26;
_globalY = y div 26;
var _room = scr_dungeonGetRoom(_globalX, _globalY);
scr_dungeonTileSetType(_room, _globalX - _room.X, _globalY - _room.Y, "Exit");
