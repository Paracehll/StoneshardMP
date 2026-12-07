event_inherited();

if (stage != 0)
    stage--;

HasBleed = function()
{
    var _size = array_length(bleedMap);
    var _hasBleed = false;
    
    for (var i = 0; i < _size; i++)
    {
        var bleed_index = __asset_get_index("o_db_bleed_" + bleedMap[i]);
        _hasBleed = scr_instance_exists_in_list(bleed_index, o_player.buffs) || _hasBleed;
    }
    
    return _hasBleed;
};

if (HasBleed())
    bleedChange = 0;

if (stage == 0)
{
    if (scr_chance_value(bleedChange))
    {
        var _size = array_length(bleedMap) - 1;
        var _part = bleedMap[irandom(_size)];
        var _duration = irandom_range(3, 9);
        scr_bleedChange(5376, _part, _duration, o_player.Bleeding_Resistance);
        bleedChange = 0;
        scr_random_speech("bloodFeverBleed", 100, 5376, true);
    }
    
    bleedChange += (0.01 + (0.001 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1)));
    var _bleed_max_chance = 6 * ((100 - o_player.Bleeding_Resistance) / 100);
    
    if (bleedChange >= _bleed_max_chance)
        bleedChange = _bleed_max_chance;
}
