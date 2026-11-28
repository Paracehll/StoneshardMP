var _currentFloor = scr_dungeonGetCurrentFloorNumber();
scr_dungeonDeleteSeedInGlobalmap(_currentFloor);

if (_currentFloor == 1)
{
    switch (settings.Modification)
    {
        case "trapgate":
            scr_globaltile_dungeon_set("cageOpend", -1);
            break;
    }
}

instance_destroy();
room_restart();
