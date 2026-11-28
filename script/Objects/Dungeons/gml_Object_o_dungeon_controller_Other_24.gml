__dsDebuggerMapClear(floorGraph);
var _sizeCustomRooms = array_length(global.customDungeonSetting);
var _nodesArray = array_create(0);
var _connectsArray = array_create(0);

for (var i = 0; i < _sizeCustomRooms; i++)
{
    var _targetArray = ((i % 2) == 0) ? _nodesArray : _connectsArray;
    array_push(_targetArray, global.customDungeonSetting[i]);
}

if (_sizeCustomRooms > 1)
{
    var _roomSize = array_length(_nodesArray);
    
    var _NodeGetter = function(arg0)
    {
        var _node = scr_dungeonGetNodeByName(floorGraph, arg0);
        var _isSecret = string_count("secret", string_lower(arg0)) > 0;
        var _roomtype = _isSecret ? "Secret" : "None";
        
        if (_node == -4)
        {
            var _struct = scr_dungeonGetRoomStructByName(arg0);
            _struct.X = 200;
            _struct.Y = 200;
            _node = scr_dungeonCreateRoomNode(floorGraph, arg0, _roomtype, _struct);
        }
        
        return _node;
    };
    
    for (var i = 0; i < (_roomSize - 1); i++)
    {
        var _nodeA = _NodeGetter(_nodesArray[i]);
        var _nodeB = _NodeGetter(_nodesArray[i + 1]);
        var _roomDirection = _connectsArray[i];
        randomize();
        scr_dungeonWeldingTwoRooms(_nodeA, _roomDirection, _nodeB);
        scr_dungeonFloorSeedSet();
        scr_dungeonAddRoomEdge(floorGraph, _nodesArray[i], _roomDirection, _nodesArray[i + 1], true);
    }
}
else
{
    scr_dungeonCreateRoomNode(floorGraph, _nodesArray[0], "None", scr_dungeonGetRoomStructByName(_nodesArray[0]));
}

global.customDungeonSetting = -4;
