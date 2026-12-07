function scr_dungeonMarkExitEnterTile(arg0, arg1)
{
    var _newX = arg0.x div 26;
    var _newY = arg0.y div 26;
    var _currentRoom = scr_dungeonGetRoom(_newX, _newY);
    _newX -= _currentRoom.X;
    _newY -= _currentRoom.Y;
    scr_dungeonTileSetType(_currentRoom, _newX, _newY, arg1);
}
