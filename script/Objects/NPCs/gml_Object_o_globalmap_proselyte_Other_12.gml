event_inherited();

for (var i = influence; i > -influence; i--)
{
    for (var j = influence; j > -influence; j--)
    {
        var newX = gridX + i;
        var newY = gridY + j;
        newX = clamp(newX, 0, global.worldWidth - 1);
        newY = clamp(newY, 0, global.worldHeight - 1);
        var spawnerSettings = ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings");
        ds_map_set(ds_map_find_value(spawnerSettings, "NpcSpawnChance"), "o_Bandit", 0.5);
    }
}
