if (!instance_exists(o_player))
    exit;

gridX = x div 26;
gridY = y div 26;

if (duration)
    duration--;

if (duration == 0 && scr_tile_distance(id, 5376) <= 10)
{
    golemsCount = array_length(golemsArray);
    var _enemy = 3824;
    var _sprite = 8312;
    var _limit = scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1);
    
    if (scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1) >= 4)
    {
        _enemy = 2431;
        _sprite = 3649;
    }
    
    if (golemsCount >= _limit)
    {
        duration = -4;
        exit;
    }
    
    if (astar_get_cell(o_controller.newgrid, x div 26, y div 26) == 0)
    {
        with (scr_enemy_summon(x, y, _enemy, _sprite, id, 0.05))
        {
            isSummoning = true;
            ownerId = other.id;
            callerId = other.callerId;
        }
        
        duration = irandom_range(17 - scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1), 24 - (2 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1)));
    }
    else
    {
        duration++;
    }
}
