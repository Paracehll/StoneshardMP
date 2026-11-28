event_inherited();

if (!instance_exists(o_dungeon_controller))
    exit;

objectArray = array_create(0);
secretObject = array_create(0);
secretWall = scr_dungeonGetWallsPreset("wall");
secretWallBottom = scr_dungeonGetWallsPreset("wallBottom");
isVertical = false;
secretType = "SecretNorthExit";
depth = -y + 18;
is_open = false;
is_execute = false;
is_cave = o_dungeon_controller.settings.DungeonType == "Cave";
grid_x = x div 26;
grid_y = y div 26;
