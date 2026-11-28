function scr_enemyGenerateSeed()
{
    var _seed = scr_globaltile_seed_get("mobsSeed", global.playerGridX, global.playerGridY);
    
    if (_seed == -1)
        _seed = global.seed;
    
    return (((x_start div 26) + 1) * (room_width div 26)) + ((y_start div 26) + 1) + ((_seed + 1) * 150 * 150);
}
