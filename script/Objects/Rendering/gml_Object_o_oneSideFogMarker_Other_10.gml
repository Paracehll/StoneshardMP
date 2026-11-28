depth = 0;
var _gridY = y div 26;
var _gridX = x div 26;
var _playerX = o_player.x div 26;
var _playerY = o_player.y div 26;

switch (image_index)
{
    case 0:
        if (_playerY > _gridY)
            wallgrid_remove(_gridX, _gridY, 1);
        
        if (_playerY < _gridY)
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 1:
        if (_playerX > _gridX)
            wallgrid_add(_gridX, _gridY, 1);
        
        if (_playerX < _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        
        break;
    
    case 2:
        if (_playerX < _gridX)
            wallgrid_add(_gridX, _gridY, 1);
        
        if (_playerX > _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        
        break;
    
    case 3:
        if (_playerY < _gridY)
            wallgrid_remove(_gridX, _gridY, 1);
        
        if (_playerY > _gridY)
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 4:
        if (_playerY >= _gridY && _playerX <= _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        
        if (_playerY < _gridY || _playerX > _gridX)
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 5:
        if (_playerY >= _gridY && _playerX >= _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        
        if (_playerY < _gridY || _playerX < _gridX)
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 6:
        if (_playerY <= _gridY && _playerX <= _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        
        if (_playerY > _gridY || _playerX > _gridX)
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 7:
        if (_playerY <= _gridY && _playerX >= _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        
        if (_playerY > _gridY || _playerX < _gridX)
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 8:
        if (_playerY < _gridY && _playerX == _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        else
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 9:
        if (_playerY > _gridY && _playerX == _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        else
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 10:
        if (_playerY == _gridY && _playerX < _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        else
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
    
    case 11:
        if (_playerY == _gridY && _playerX > _gridX)
            wallgrid_remove(_gridX, _gridY, 1);
        else
            wallgrid_add(_gridX, _gridY, 1);
        
        break;
}
