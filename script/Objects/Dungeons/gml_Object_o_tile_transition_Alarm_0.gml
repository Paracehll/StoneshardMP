event_inherited();
var nextX = global.playerGridX + dX;
var nextY = global.playerGridY + dY;
var biome = scr_globaltile_get("Biome", nextX, nextY);
var collision = scr_globaltile_get("Collision", nextX, nextY);

if (nextX < 2 || nextX >= (global.worldWidth - 1) || nextY < 2 || nextY >= (global.worldHeight - 1) || biome == "Mount" || collision)
    instance_destroy();
