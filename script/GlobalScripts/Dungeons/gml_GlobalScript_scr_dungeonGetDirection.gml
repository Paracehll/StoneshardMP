function scr_dungeonGetDirection(arg0)
{
    var _DIRECTION = [[0, -1, "north"], [-1, 0, "west"], [1, 0, "east"], [0, 1, "south"]];
    return _DIRECTION[arg0];
}
