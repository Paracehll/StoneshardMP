canRepeat = true;
event_inherited();

if (npcBoost != -4)
{
    for (var i = 0; i < array_length(npcBoost); i++)
    {
        var boostMob = npcBoost[i];
        var newChance = boostMob[0];
        var npc = boostMob[1];
        
        if (!is_array(npc))
            npc = [npc];
        
        for (var _x = -2; _x < 2; _x++)
        {
            for (var _y = -2; _y < 2; _y++)
            {
                var newX = gridX + _x;
                var newY = gridY + _y;
                
                if (newX < 0 || newX > (global.worldWidth - 1) || newY < 0 || newY > (global.worldHeight - 1))
                    continue;
                
                var spawnerSettings = ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings");
                
                for (i = 0; i < array_length(npc); i++)
                    ds_map_set(ds_map_find_value(spawnerSettings, "NpcSpawnChance"), object_get_name(npc[i]), newChance);
            }
        }
    }
}
