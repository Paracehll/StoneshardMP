var _roomArray = array_create(0);
var _tempRoomNumber = 30;
var _bigRoomNumber = roomsNumberReadOnly.entranceRoom + roomsNumberReadOnly.ascentRoom + roomsNumberReadOnly.hubRoom + roomsNumberReadOnly.smallHubRoom + roomsNumberReadOnly.loopRoom;
graphGrid = __dsDebuggerGridCreate(_tempRoomNumber, _tempRoomNumber);
_starPointX = _tempRoomNumber div 2;
_starPointY = _tempRoomNumber div 2;
activeGridX = _starPointX;
activeGridY = _starPointX;
gridId = 0;

for (var _gridX = 0; _gridX < _tempRoomNumber; _gridX++)
{
    for (var _gridY = 0; _gridY < _tempRoomNumber; _gridY++)
        ds_grid_set(graphGrid, _gridX, _gridY, new ctr_cell());
}

var _BuildBrunch = function(arg0, arg1, arg2)
{
    var _GetNeighborDirection = function(arg0, arg1)
    {
        for (var i = 0; i < UnknownEnum.Value_4; i++)
        {
            var _direction = scr_dungeonGetDirection(i);
            var _x = arg0 + _direction[0];
            var _y = arg1 + _direction[1];
            
            if (ds_grid_get(graphGrid, _x, _y).Collision)
                return i;
        }
        
        return -4;
    };
    
    var _maxNeighbour = settings.HasLoop ? 3 : 2;
    var _rnd = 0;
    
    for (var i = 0; i < arg0; i++)
    {
        var _errorCount = 0;
        var _x, _y, nbCount, _dir;
        
        do
        {
            _errorCount++;
            
            if ((i % 3) == 0)
            {
                var _neighborDirection = _GetNeighborDirection(activeGridX, activeGridY);
                var _exDir = scr_dungeonGetMirrowDirection(_neighborDirection);
                
                do
                    _rnd = irandom(3);
                until (_rnd != _exDir);
            }
            else
            {
                _rnd = irandom(3);
            }
            
            if (ds_grid_get(graphGrid, activeGridX, activeGridY).Name == "0")
                _rnd = irandom_range(1, 3);
            
            _dir = scr_dungeonGetDirection(_rnd);
            _x = activeGridX + _dir[0];
            _y = activeGridY + _dir[1];
            nbCount = scr_dungeonGraphGridGetNeighborCount(_x, _y);
            
            if (_errorCount > 6)
                exit;
        }
        until (!ds_grid_get(graphGrid, _x, _y).Collision && nbCount < _maxNeighbour);
        
        if (array_length(arg1) == arg2)
            exit;
        
        scr_dungeonGraphGridWriteCell(arg1, _dir, ds_grid_get(graphGrid, activeGridX, activeGridY).Name);
    }
};

if (settings.Tier <= 2 && settings.QuestType == "crypt_Manuscripts")
{
    _bigRoomNumber += 1;
    settings.RoomsNumbers.smallHubRoom += 1;
}

if (settings.QuestType == "crypt_SoulWells" || settings.QuestType == "catacombs_DeadBodies")
{
    var _questRoomNumbers = scr_dungeonGetQuestRoomNumber();
    _bigRoomNumber += _questRoomNumbers;
}

ds_grid_set(graphGrid, activeGridX, activeGridY, new ctr_cell(true, "0", activeGridX, activeGridY));
array_push(_roomArray, ds_grid_get(graphGrid, activeGridX, activeGridY));
var _rnd = irandom_range(1, 3);
var _dir = scr_dungeonGetDirection(_rnd);
scr_dungeonCreateRoomNode(floorGraph, ds_grid_get(graphGrid, activeGridX, activeGridY).Name);
scr_dungeonGraphGridWriteCell(_roomArray, _dir, "0");
var _hasLoop = false;
var _hubsroom = settings.RoomsNumbers.hubRoom + settings.RoomsNumbers.smallHubRoom + o_dungeon_observer.extraHub;

if (settings.DungeonType != "Cave")
{
    if (o_dungeon_observer.numberOfBadRestart > 10)
    {
        o_dungeon_observer.numberOfBadRestart = 0;
        o_dungeon_observer.extraHub++;
    }
}

do
{
    var _size = array_length(_roomArray) - 1;
    _rnd = _roomArray[irandom(_size)];
    scr_dungeonGraphGridSetActiveCell(_rnd.X, _rnd.Y);
    
    if (settings.HasLoop && !_hasLoop && settings.RoomsNumbers.hubRoom > 0)
    {
        _hasLoop = true;
        scr_dungeonGraphGridSetActiveCell(_starPointX, _starPointY);
        scr_dungeonGraphGridWriteCell(_roomArray, scr_dungeonGraphGridGetNeighborRandom(activeGridX, activeGridY), "0");
        _hubsroom--;
        var _localGridX = activeGridX;
        var _localGridY = activeGridY;
        var _direction = [0, 1, 2, 3];
        array_shuffle(_direction);
        
        for (var i = 1; i < 4; i++)
        {
            var newDir = scr_dungeonGetDirection(_direction[i]);
            
            if (ds_grid_get(graphGrid, _localGridX + newDir[0], _localGridY + newDir[1]).Collision != true)
            {
                scr_dungeonGraphGridWriteCell(_roomArray, newDir, "2");
                scr_dungeonGraphGridSetActiveCell(_localGridX, _localGridY);
                _hubsroom--;
                
                if (_hubsroom <= 0)
                    break;
            }
        }
    }
    
    if (scr_dungeonGraphGridGetNeighborCount(_starPointX, _starPointY) < 2)
    {
        scr_dungeonGraphGridSetActiveCell(_starPointX, _starPointY);
        scr_dungeonGraphGridWriteCell(_roomArray, scr_dungeonGraphGridGetNeighborRandom(activeGridX, activeGridY), "0");
        _hubsroom--;
    }
    else
    {
        var _brunchNumber = (settings.Tier == 1) ? 1 : irandom_range(2, 4);
        _BuildBrunch(_brunchNumber, _roomArray, _bigRoomNumber);
    }
}
until (array_length(_roomArray) >= _bigRoomNumber);

var _maxY = 0;
var _isFirst = false;
var _width = ds_grid_width(graphGrid);
var _height = ds_grid_height(graphGrid);
var _minX, _minY, _maxX;

for (var _x = 0; _x < _width; _x++)
{
    for (var _y = 0; _y < _height; _y++)
    {
        var _room = ds_grid_get(graphGrid, _x, _y);
        
        if (_room.Collision)
        {
            if (!_isFirst)
            {
                _isFirst = true;
                _minX = _x;
                _minY = _y;
                _maxX = _x;
                _maxY = _y;
            }
            else
            {
                _minX = (_x < _minX) ? _x : _minX;
                _minY = (_y < _minY) ? _y : _minY;
                _maxX = (_x > _maxX) ? _x : _maxX;
                _maxY = (_y > _maxY) ? _y : _maxY;
            }
        }
    }
}

ds_grid_set_grid_region(graphGrid, graphGrid, _minX, _minY, _maxX, _maxY, 0, 0);
ds_grid_resize(graphGrid, (_maxX - _minX) + 1, (_maxY - _minY) + 1);
event_user(2);

enum UnknownEnum
{
    Value_4 = 4
}
