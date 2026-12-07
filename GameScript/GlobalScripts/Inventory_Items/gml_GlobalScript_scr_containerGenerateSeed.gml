function scr_containerGenerateSeed(arg0, arg1)
{
    var _seed = scr_globaltile_seed_get("containersSeed", global.playerGridX, global.playerGridY);
    
    if (_seed == -1)
        _seed = global.seed;
    
    return ((arg0 + 1) * (room_width div 26)) + (arg1 + 1) + ((_seed + 1) * 150 * 150);
}
